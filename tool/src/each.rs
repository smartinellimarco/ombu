use std::collections::BTreeSet;
use std::sync::{Arc, Mutex, mpsc};
use std::time::Duration;

use anyhow::Result;

const HANGS: Duration = Duration::from_secs(10);

// Does the same work with many things at once, and answers what came of each, and the ones that hang. The
// scanner of a grammar can go round forever and nothing stops it, so the threads are left alone: what was
// begun and says nothing for a while is what hangs.
pub fn each<T: Send + 'static>(
    things: Vec<String>,
    work: impl Fn(&str) -> T + Send + Sync + 'static,
) -> Result<(Vec<T>, Vec<String>)> {
    let mut left = things.len();
    let work = Arc::new(work);
    let todo = Arc::new(Mutex::new(things));
    let begun = Arc::new(Mutex::new(BTreeSet::new()));
    let (done, finished) = mpsc::channel();

    for _ in 0..std::thread::available_parallelism()?.get() {
        let (work, todo, begun, done) = (work.clone(), todo.clone(), begun.clone(), done.clone());

        std::thread::spawn(move || {
            loop {
                let Some(thing) = todo.lock().unwrap().pop() else { break };

                begun.lock().unwrap().insert(thing.clone());

                let said = work(&thing);

                begun.lock().unwrap().remove(&thing);

                if done.send(said).is_err() {
                    break;
                }
            }
        });
    }

    let mut out = Vec::new();

    while left > 0 {
        let Ok(said) = finished.recv_timeout(HANGS) else { break };

        left -= 1;
        out.push(said);
    }

    let hang = begun.lock().unwrap().iter().cloned().collect();

    Ok((out, hang))
}
