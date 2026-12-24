class MatterSwitchCommand < Formula
  desc "Run local commands from virtual Matter plugs"
  homepage "https://github.com/legnoh/matter-switch-command"
  url "https://github.com/legnoh/matter-switch-command/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "4b925b42f0fa98291a034479937bd8f967d6786f907e970b24c7b8761cbb46c7"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "ci", "--include=dev", "--ignore-scripts", "--no-audit"
    system "npm", "run", "build"
    system "npm", "prune", "--omit=dev", "--ignore-scripts", "--no-audit"
    libexec.install "dist", "node_modules", "package.json"
    (bin/"matter-switch-command").write <<~SH
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/dist/cli.js" "$@"
    SH
  end

  def caveats
    <<~EOS
      Run matter-switch-command init and edit ~/.matter-switch-command/config.yml.
      Start the service, then run matter-switch-command pair.
    EOS
  end

  service do
    run [opt_bin/"matter-switch-command", "serve"]
    keep_alive true
    log_path var/"log/matter-switch-command.log"
    error_log_path var/"log/matter-switch-command.log"
  end

  test do
    system bin/"matter-switch-command", "init"
    assert_match "1 switches OK", shell_output("#{bin}/matter-switch-command validate")
    assert_match "Hello from Matter", shell_output("#{bin}/matter-switch-command test hello")
  end
end
