_: final: prev: {
  mcp-nixos = prev.mcp-nixos.override {
    python3Packages = final.python3Packages.overrideScope (_: pythonPrev: {
      fastmcp = pythonPrev.fastmcp.overridePythonAttrs (old:
        final.lib.optionalAttrs (old.version == "3.4.7") {
          # shortcut: the snapshot lacks `issuer`, remove when upstream fixes it.
          disabledTestPaths =
            (old.disabledTestPaths or [])
            ++ ["tests/server/auth/test_oauth_proxy_storage.py::TestOAuthProxyStorage::test_storage_data_structure"];
        });
    });
  };
}
