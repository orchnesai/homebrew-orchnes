class Orchnes < Formula
  desc "Validate, install, and export portable Agent Skills"
  homepage "https://github.com/orchnesai/orchnes-cli"
  url "https://github.com/orchnesai/orchnes-cli/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "7da52c50ab45040fc49908b7855573d3ac567e00aa4e72121ab67d4601e244da"
  license "MIT"

  depends_on :macos

  resource "orchnes-binary" do
    on_arm do
      url "https://github.com/orchnesai/orchnes-cli/releases/download/v0.3.0/orchnes-aarch64-apple-darwin"
      sha256 "9105cd118bfa13cd5dd1132c7cd0612e5eaacb0882f29846729559317b8e3e4b"
    end

    on_intel do
      url "https://github.com/orchnesai/orchnes-cli/releases/download/v0.3.0/orchnes-x86_64-apple-darwin"
      sha256 "42964edf7266f9c485ee784e62e4b4f97adc77912117ab7318c8cb884435d6ed"
    end
  end

  deny_network_access!

  def install
    resource("orchnes-binary").stage do
      if Hardware::CPU.arm?
        bin.install "orchnes-aarch64-apple-darwin" => "orchnes"
      else
        bin.install "orchnes-x86_64-apple-darwin" => "orchnes"
      end
    end
    prefix.install "LICENSE"
  end

  test do
    assert_match "orchnes #{version}", shell_output("#{bin}/orchnes --version")
    (testpath/"skills/demo/SKILL.md").write <<~MARKDOWN
      ---
      name: demo
      description: A synthetic portable skill for package installation tests.
      ---
      Read `references/example.md` for the expected response.
    MARKDOWN
    (testpath/"skills/demo/references/example.md").write "portable-demo-ok\n"
    assert_match "1 skills checked, 0 errors", shell_output("#{bin}/orchnes --skills-dir skills validate")
    system bin/"orchnes", "--skills-dir", "skills", "install", "--target", "agents", "--dest", "exported", "demo"
    assert_equal "portable-demo-ok\n", (testpath/"exported/.agents/skills/demo/references/example.md").read
    (testpath/"skills/demo/references/example.md").unlink
    assert_match "references/example.md", shell_output("#{bin}/orchnes --skills-dir skills validate 2>&1", 1)
  end
end
