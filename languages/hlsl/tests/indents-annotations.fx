uniform float strength <
    ui_type = "slider";
    ui_min = 0.0;
> = 1.0;

technique show <
    ui_label = "Show";
>
{
    pass
    {
        VertexShader = vertex;
    }
}
