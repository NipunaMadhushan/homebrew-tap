class Cenv < Formula
  desc "Conda-style environments for Claude Code"
  homepage "https://github.com/NipunaMadhushan/cenv"
  url "https://github.com/NipunaMadhushan/cenv/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "cf6be817a92696e6a75e5cb2e7fb4f052af640e2c076f6ca59a78fd73fa6fcfa"
  license "Apache-2.0"

  def install
    bin.install "bin/cenv"
    bash_completion.install "completions/cenv.bash" => "cenv"
    zsh_completion.install "completions/_cenv"
    fish_completion.install "completions/cenv.fish"
  end

  def caveats
    <<~EOS
      Create your environments root (default ~/claude-envs) with:
        cenv init
    EOS
  end

  test do
    assert_match "cenv #{version}", shell_output("#{bin}/cenv version")
    ENV["CENV_ROOT"] = (testpath/"root").to_s
    system bin/"cenv", "init"
    system bin/"cenv", "create", "demo"
    assert_path_exists testpath/"root/envs/demo/CLAUDE.md"
    assert_match "demo", shell_output("#{bin}/cenv list")
    system bin/"cenv", "export", "demo", "-o", testpath/"demo.yml"
    system bin/"cenv", "create", "copy", "--file", testpath/"demo.yml"
    assert_match "copy", shell_output("#{bin}/cenv list")
  end
end
