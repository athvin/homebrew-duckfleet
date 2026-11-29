class DbtDuckfleet < Formula
  desc "dbt-core v2 with DuckFleet as a built-in adapter"
  homepage "https://github.com/athvin/dbt"
  version "0.1.14"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.14/dbt-darwin-aarch64.tar.gz"
      sha256 "e940cc757e874b13b3284107c386bbae0db7f3249edffe2b0d6f2d2c5e458ba8"
    end
    on_intel do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.14/dbt-darwin-x86_64.tar.gz"
      sha256 "b602abdd95108650c84273e1c5e2142213a13ed56c79bb75c5be6e64130e7e56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.14/dbt-linux-aarch64.tar.gz"
      sha256 "e8463abd631077cd8cf040de9b340ba014be4a3f6bd806d5aa108f637744f989"
    end
    on_intel do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.14/dbt-linux-x86_64.tar.gz"
      sha256 "514c9f713197e25bb797c2aa8fd84eb1ddd1d0d8605761a9f298a27ce86596bd"
    end
  end

  # Installs a `dbt` command: unlink any other dbt (pip, pipx) on PATH first.
  def install
    bin.install "dbt"
  end

  test do
    assert_match "dbt", shell_output("#{bin}/dbt --version")
  end
end
