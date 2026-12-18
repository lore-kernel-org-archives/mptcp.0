Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617803;
	b=zlyXFcM/2e7XUfno4dv7sAb82ARA2C0IVu7P+1g6WKLjvCCKBYU6Vz8sN1nrW6lYWbQt
	 6C/PMsxlxIxxPgjoAxl3ORXoOjE8pwq+GPA/o45FWYYqbvqxJ0urX7jlJecF4xvgM3EAs
	 6oxZsSSOeVvfrcCbFcj87mrL7N2GmzXnBC0LHuvZZ5C8eWg5PTif4ZvGzR5nU6gqlWyLE
	 +ucSl5mEta1rz3l0scFDGca3zb/dR9rjSNXm7qH/1MprEFqYWZI61bgSJg7gOLx/TlJTj
	 NGsykkXotkQR7aOQsBH2oHJUtKq092EaDa0g8KWO1ZVtAgZZrLR0/l4SSW58MEjUH6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617803;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iluzM5CIVw53yJo7BumZNxdvFtB4ZQZqdCaOWVKhP4w=;
	b=JqZUMtV0ITZVB6FOa1GUpFgnZRSPi5jlAJeQwsXl8V8J8P+kbZVn0T1JFc3Nam1xcgV3
	 tCX1EilhSdW48ftQPRbY+92k3/aXDpoCJ/1iy8HYEd9xssY3iiyE5hbGdshAyphCN3gyd
	 EkKg0iQJIM9O2b8OFdNUlVurQ53/n9GsAmQHs/tWkhIEf89kDYfUbn3lMdJy6wnzLd/02
	 fK4WnHK6tVB5imPCx4wMlZCRbcPFfXI9FvHjW5w/nqO5jdYrrJ3rV/3BbEjyiKgUtFzRn
	 EX+QQMBausvv3hEBConXZP/pF87wTVNi0m9+9liG/tnJp7DScCs/pvvSCCvfaDUkwEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYKrfl2K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34BAF606A32D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 18:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYKrfl2K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEE6C1F000D9;
	Fri, 18 Dec 2026 18:16:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617802;
	bh=iluzM5CIVw53yJo7BumZNxdvFtB4ZQZqdCaOWVKhP4w=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KYKrfl2KLUQLIKkaf8UX1bx0FBdTezSmodSYFmUgD24KuUmUmf8HuPW/v3ZKxNdEk
	 +KIk3CDg08NYzmT8p8hOt4jlCZwvyvE0dNJez/N6Zow+TNfy+00Mwj+BTY+PeCsSsu
	 vvaEGHWe8bm8m06ki+NIoxt7PqBC7uIehwHZjV/eMnW5kH2zDbV8A5Tht32hNNrQzg
	 TC+uvA4WPAYKyaJAKpSz/8wsfaOUQMw2GPIxSa5cOiPxxUVyc30u9sdwfd9+zrgJYi
	 MeuPowqyH3Jrk8h8mOTqKZpoOTk6G1pOCYcN7Wgy5HaGwTWZ/mK0ScIpIsmLEBfowQ
	 Xs3R8F5djumjA==
Message-ID: <sashiko-outbox-278366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v6 14/15] selftests: mptcp: join:
 explicitly remove userspace pm addresses
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-14-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
 <20261218-mptcp-pm-userspace-id0-case-v6-14-97023dab5c3e@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:16:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: mptcp: early exit in userspace_pm_has_addr() orphans
  run_tests()
--

commit ec7f47ec4b6ebbfc4fbfe345ebc16627819b2f29
Author: Geliang Tang <geliang@kernel.org>

selftests: mptcp: join: explicitly remove userspace pm addresses

This commit updates the userspace PM subtests in mptcp_join.sh to
explicitly remove address IDs after subflow deletion, while checking
whether the address is still present for compatibility with older
kernels.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/test=
ing/selftests/net/mptcp/mptcp_join.sh
> index a3cf414d5e673..56ebff65864f3 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh

[ ... ]

> @@ -3964,6 +3964,14 @@ userspace_pm_get_addr()
>  	ip netns exec $1 ./pm_nl_ctl get $2 token $tk
>  }
> =20
> +# $1: ns ; $2: id
> +# With older kernels, an address was removed with its subflow
> +userspace_pm_has_addr()
> +{
> +	[ -n "$(userspace_pm_get_addr $1 $2 2>/dev/null)" ] ||
> +		mptcp_lib_fail_if_expected_feature "addr kept after rm_sf"
> +}
> +
>  userspace_pm_chk_dump_addr()
>  {
>  	local ns=3D"${1}"

[Severity: Low]
Can calling mptcp_lib_fail_if_expected_feature() here exit the script
while the background run_tests() subshell is still running?

When SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES=3D1 and userspace_pm_get_addr()
returns empty after userspace_pm_rm_sf(),
mptcp_lib_fail_if_expected_feature() exits directly from the parent shell,
bypassing mptcp_lib_kill_group_wait $tests_pid in userspace_tests().

The exit trap cleanup() removes temporary files and tears down ns1 and ns2
via cleanup_partial() -> mptcp_lib_ns_exit() -> cleanup_ns(), but it does
not terminate tests_pid because that subshell runs in the root netns and
its PID is stored in a local variable.

Once cleanup_ns() kills the mptcp_connect processes, the orphaned
tests_pid wakes up in do_transfer(), recreates and leaks /tmp/${ns}.out
through mptcp_lib_nstat_get(), and emits fail_test() output after script
exit.

Tracking tests_pid in a global variable and calling
mptcp_lib_kill_group_wait on it in cleanup() before tearing down temporary
files and namespaces would avoid the race and leaked files.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-mptcp-pm-u=
serspace-id0-case-v6-0-97023dab5c3e@kernel.org?part=3D14
