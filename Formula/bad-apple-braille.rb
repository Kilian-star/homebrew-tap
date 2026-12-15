class BadAppleBraille < Formula
  desc "2000x1500 Subpixel Unicode Braille Bad Apple!! Studio"
  homepage "https://github.com"
  url "https://github.com/Kilian-star/bad-apple-braille/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "33e0298c95b6b8bd90f86a21118fd8a916e81ef3c2a93c819d542d0b153337cc"
  license "MIT"

  depends_on "uv"

  def install
    libexec.install "bad_apple_braille.py"
    (bin/"bad-apple-braille").write <<~EOS
      #!/usr/bin/env bash
      exec "#{Formula["uv"].opt_bin}/uv" run "#{libexec}/bad_apple_braille.py" "$@"
    EOS
  end

  test do
    assert_predicate bin/"bad-apple-braille", :exist?
  end
end
