const nodeTypeName = (nodeTypes, type) =>
  /** @type {string} */ (
    Object.keys(nodeTypes).find((name) => nodeTypes[name] === type)
  );

const replaceRequestKeys = (request) =>
  /** @type {T} */
  (
    Array.isArray(request)
      ? request.map(replaceRequestPartKeys)
      : replaceRequestPartKeys(request)
  );

const a = b
  ? c
  : /** @type {SheetOptions} */ (
//                                      ^ 4 eof
      isBlock
        ? block
        : info.as === EMBEDDED_STYLESHEET
          ? embedded
          : sheet
    );
