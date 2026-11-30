class DbtDuckfleet < Formula
  desc "dbt-core v2 with DuckFleet as a built-in adapter"
  homepage "https://github.com/athvin/dbt"
  version "0.1.17"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.17/dbt-darwin-aarch64.tar.gz"
      sha256 "e16748029374542a71c8de28e5e76bdc17c5b03d6130d027ddeddac7a9c4596e"
    end
    on_intel do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.17/dbt-darwin-x86_64.tar.gz"
      sha256 "99093aecaedbe5ff8742633a4740a22153ab3cfe42ad2bea204f37ddac17ac22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.17/dbt-linux-aarch64.tar.gz"
      sha256 "4d4d43c126447ab024677fbbe55070c8bd379f77df98df5e2477a0c5b3005705"
    end
    on_intel do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.17/dbt-linux-x86_64.tar.gz"
      sha256 "b76e8ef5c41e938d064c2beea7b20060cf88fc25009564f375ee0d189c6bdb9a"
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
