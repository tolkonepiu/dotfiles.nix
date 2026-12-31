_: final: prev: {
  mcp-nixos = prev.mcp-nixos.override {
    python3Packages = final.python3Packages.overrideScope (_: pythonPrev: {
      fastmcp = pythonPrev.fastmcp.overridePythonAttrs (old:
        final.lib.optionalAttrs (old.version == "3.4.7") {
          # shortcut: the snapshot lacks `issuer`, remove when upstream fixes it.
          disabledTestPaths =
            (old.disabledTestPaths or [])
            ++ ["tests/server/auth/test_oauth_proxy_storage.py::TestOAuthProxyStorage::test_storage_data_structure"];

          # Keep fixture sessions alive: Python can reuse an id after a session is freed.
          postPatch =
            (old.postPatch or "")
            + ''
              substituteInPlace tests/server/providers/proxy/test_stateful_proxy_client.py \
                --replace-fail 'states: dict[int, int]' 'states: dict[object, int]' \
                --replace-fail 'key = id(context.session)' 'key = context.session'
            '';
        });
    });
  };
}
