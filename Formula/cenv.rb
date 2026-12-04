class Cenv < Formula
  desc "Conda-style environments for Claude Code"
  homepage "https://github.com/NipunaMadhushan/cenv"
  url "https://github.com/NipunaMadhushan/cenv/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "5f35a8a5d79bad3ea8c241f7ce556aa6c5a2c46653b57f5f32810cca7f154cb0"
  license "Apache-2.0"

  def install
    bin.install "bin/cenv"
    bash_completion.install "completions/cenv.bash" => "cenv"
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
  end
end
