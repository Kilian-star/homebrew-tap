class BadAppleHalfblocks < Formula
  desc "8000x6000 Subpixel 8-Core Unicode Half-Block Bad Apple!! Studio"
  homepage "https://github.com"
  url "https://github.com/Kilian-star/bad-apple-halfblocks/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "b470d3f7686b528778458520341b45895c1d4b8cf75ae82dabb74183afaf5c74"
  license "MIT"

  depends_on "uv"

  def install
    libexec.install "bad_apple_halfblocks.py"
    (bin/"bad-apple-halfblocks").write <<~EOS
      #!/usr/bin/env bash
      exec "#{Formula["uv"].opt_bin}/uv" run "#{libexec}/bad_apple_halfblocks.py" "$@"
    EOS
  end
end
