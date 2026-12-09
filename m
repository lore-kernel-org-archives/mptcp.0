Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800258;
	b=UBYnb0fe150MJLCeOiinN8uqizEtKvVvmuifJcjeMkxYWtbqCUxxCIwYtUekv8jWSTJY
	 maC0i9USLJ0zrpOw8MFrXlY0Zq2GPCaUPu5ojbX+C0j7YBA4ESwqMaZtnnrhssaaKmrxf
	 mnq5vlp5uAQVFBfnNM2wz8WqqWHSNWyvaOweL3+bi1DffTy6Vc/e5ID070jWctOXsLv11
	 mfivXK6MjP5XLvfGINvEbMYL8SugdDp+oupASdI6EQ7DQHfD9vZ3NhJvaO5bqzF2SpXvi
	 s2BmtkiGAeLWy0/G+LQIMYduRcI7bi2RnA7XnRV3FomI59BNJQa/8i9S7m13EebaR2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800258;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=akOfPKIOAlsDyQzQiCWMMaz6RnhnxSuZCTXsWPHIJBs=;
	b=uZpQBMbjzk/RyM0uDDMQphZA+ZX+LChamkXhitu2JLgjLQDXjLW+1Imh/0ji8b1Xjh40
	 +fH7CNSYl6/Mshvke9JeQ/XQxvQjws1hzVQB+KElwrNXKtnXSNMizYkH/NR60ZLaT9TlW
	 VC2yxe8jrsH6VXUJRrE2p9AjdoGHzRMUSmTtixM4uTX7HTTI+lkOR0zdOSEa0JEApVgrl
	 KUOUc0kYqr5BFPXPUfxZiORKipXG7pt0Pk4ksvjOfms2497oaLuWVwOanrxTMyulfAkOc
	 tc08M44FQcfhN0QghSS3eO4YZXZeOOG/Wrln2X4arOdoGE5zaSbY4Yoonn/YfL3Mukw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVqr6SYK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B06B606A32F
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 07:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVqr6SYK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9B671F00A04;
	Wed,  9 Dec 2026 07:10:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800257;
	bh=akOfPKIOAlsDyQzQiCWMMaz6RnhnxSuZCTXsWPHIJBs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mVqr6SYKButOHIcnTiMtUQGO5rYK/aG5Agxzc7Ms77MPQDdZ4yvNTuHeJ2q2/xqEU
	 gYn+441xFG6ndgRkz3lie2FHKImHSp0XFPzkbo9xAXv6egnSzoqfXdYoKJGqG1QNs1
	 dXjE/7sXjMpgMHYnHwfzf027Wzm/tfZpiKC8KpRavZ+8UMZBHinLtUyfA6v0YwETCX
	 CCujSAsb+zXmshNhmtvVFGAk3s5HNBfO+LWMT3l6R0XtaZczo7ijYm86ATQoV86gkj
	 rfGxcXkXY70TXIiB+0332l7jcQW1LC2/aTnX33vA9QL/gZsz1dSJUmPGlLZaeV9iKh
	 DAdEcWkHOS+7Q==
Message-ID: <sashiko-outbox-258203@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v13 08/10] selftests: mptcp: cover
 msg_zerocopy test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <7581b08e8544322a8954a2e1b9bd619b84bb80c9.1796798997.git.tanggeliang@kylinos.cn>
References: <cover.1796798997.git.tanggeliang@kylinos.cn>
 <7581b08e8544322a8954a2e1b9bd619b84bb80c9.1796798997.git.tanggeliang@kylinos.cn>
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
Date: Wed, 09 Dec 2026 07:10:57 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] selftests: mptcp: kallsyms check probes inlined static symbol
- [Medium] selftests: mptcp: SO_ZEROCOPY check bypassed on netns/IPv6
  skip
- [Medium] mptcp: unscheduled sk_mem_charge() on SG toggle in
  mptcp_sendmsg_frag()
- [Low] selftests: mptcp: msg_zerocopy.sh skips when run outside its dir
- [Low] selftests: mptcp: missing mptcp_lib_check_tools ip in
  msg_zerocopy.sh
- [Low] selftests: mptcp: msg_zerocopy.sh bypasses mptcp_lib TAP helpers
--

commit 44c8fb2973634f41a6175fbd25938bf531eb67de
Author: Geliang Tang <geliang@kernel.org>

selftests: mptcp: cover msg_zerocopy test

This commit adds a msg_zerocopy.sh wrapper to the MPTCP selftest suite to
run the IPv4 and IPv6 MPTCP cases of ../msg_zerocopy.sh, along with the
corresponding Makefile, config, and .gitignore updates.

> diff --git a/tools/testing/selftests/net/mptcp/msg_zerocopy.sh b/tools/te=
sting/selftests/net/mptcp/msg_zerocopy.sh
> new file mode 100755
> index 0000000000000..26784dcdfd4d2
> --- /dev/null
> +++ b/tools/testing/selftests/net/mptcp/msg_zerocopy.sh
> @@ -0,0 +1,44 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +
> +. "$(dirname "${0}")/mptcp_lib.sh"
> +
> +mptcp_lib_check_mptcp

[Severity: Low]
Should this also call mptcp_lib_check_tools ip?  Without the ip utility,
../msg_zerocopy.sh fails under set -e with exit status 127 when creating
the network namespace, causing this wrapper to exit KSFT_FAIL instead of
skipping with a reason like the other scripts in this directory.

> +
> +if ! mptcp_lib_kallsyms_has "mptcp_sendmsg_zerocopy_iter$"; then
> +	mptcp_lib_pr_skip "MPTCP MSG_ZEROCOPY support is not available"
> +	exit ${KSFT_SKIP}
> +fi

[Severity: Medium]
Can mptcp_sendmsg_zerocopy_iter be missing from /proc/kallsyms even when
MPTCP MSG_ZEROCOPY is supported?

In net/mptcp/protocol.c, mptcp_sendmsg_zerocopy_iter() is static without
noinline and has only a single caller in mptcp_sendmsg().  Under standard
-O2, -Os, or LTO builds, the compiler can inline it completely or emit it
with an IPA/LTO suffix (such as .isra.0 or .llvm.<hash>) that fails the
trailing $ anchor.

When the symbol is not found, mptcp_lib_kallsyms_has() calls
mptcp_lib_fail_if_expected_feature(), which exits KSFT_FAIL when
SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES=3D1 (also contradicting the commit
message claim that a missing symbol exits KSFT_SKIP) and otherwise skips
the entire test on kernels that support the feature.

> +
> +if "$(dirname "${0}")/msg_zerocopy" -4 -t 1 check &&
> +   ! "$(dirname "${0}")/msg_zerocopy" -4 -t 1 -z check; then
> +	mptcp_lib_fail_if_expected_feature "SO_ZEROCOPY on MPTCP sockets"
> +	mptcp_lib_pr_skip "SO_ZEROCOPY on MPTCP is not available"
> +	exit ${KSFT_SKIP}
> +fi

[Severity: Medium]
Can this SO_ZEROCOPY regression check be bypassed when net.mptcp.enabled=3D0
in the caller namespace or when only IPv6 skips?

mptcp_lib_check_mptcp only checks that /proc/sys/net/mptcp/enabled exists.
If net.mptcp.enabled=3D0 in the caller namespace, msg_zerocopy -4 -t 1 check
fails with -ENOPROTOOPT and short-circuits the &&, skipping
mptcp_lib_fail_if_expected_feature().  Later, ../msg_zerocopy.sh runs in a
fresh namespace where mptcp_enabled defaults to 1 and exits 4 if
SO_ZEROCOPY fails, which the loop below silently ignores.  Under
SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES=3D1, this causes the wrapper to exit
KSFT_SKIP instead of KSFT_FAIL (or KSFT_PASS if IPv4 passes while IPv6
skips with exit code 4).

> +
> +passed=3D0
> +failed=3D0
> +
> +for fam in 4 6; do
> +	rc=3D0
> +	"$(dirname "${0}")/../msg_zerocopy.sh" "${fam}" mptcp -t 1 || rc=3D$?

[Severity: Low]
Does invoking ../msg_zerocopy.sh without changing directory to
$(dirname "${0}") cause false skips when run from outside this directory?

tools/testing/selftests/net/msg_zerocopy.sh hardcodes BIN=3D"./msg_zerocopy=
",
which resolves relative to the current working directory.  If this script
is run from another directory (or before msg_zerocopy is built),
ip netns exec fails to find ./msg_zerocopy and ../msg_zerocopy.sh converts
that failure into exit code 4, making this wrapper exit KSFT_SKIP.

> +	case "${rc}" in
> +	0)
> +		passed=3D1
> +		;;
> +	4)
> +		;;
> +	*)
> +		failed=3D1
> +		;;
> +	esac
> +done
> +
> +if [[ "${failed}" =3D=3D "1" ]]; then
> +	exit ${KSFT_FAIL}
> +fi
> +if [[ "${passed}" =3D=3D "0" ]]; then
> +	exit ${KSFT_SKIP}
> +fi
> +exit ${KSFT_PASS}

[Severity: Low]
Should this record the IPv4 and IPv6 outcomes with mptcp_lib_result_code
and print TAP output via mptcp_lib_result_print_all_tap instead of
hand-rolling passed/failed and literal 0/4 checks?  The other standalone
scripts in tools/testing/selftests/net/mptcp/ use those shared helpers for
per-subtest TAP reporting, and exiting KSFT_SKIP directly here also omits
a wrapper skip reason.

[Severity: Medium]
In earlier commit "mptcp: add MSG_ZEROCOPY support" of this series, can
mptcp_sendmsg_frag() call sk_mem_charge() without first scheduling memory
via tcp_wmem_schedule() when NETIF_F_SG becomes enabled on a subflow?

net/mptcp/protocol.c:mptcp_sendmsg_frag() {
	...
		if (skb_zcopy(skb) !=3D dfrag->ubuf) {
			tcp_mark_push(tp, skb);
			goto alloc_skb;
		}
	...
	zc =3D dfrag->ubuf && (ssk->sk_route_caps & NETIF_F_SG);
	if (!zc) {
		...
		avail =3D tcp_wmem_schedule(ssk, copy);
		...
	}
	...
	zc =3D skb_zcopy_pure(skb);
	...
	if (!zc)
		sk_mem_charge(ssk, copy);
}

If a fragment for dfrag->ubuf is queued while NETIF_F_SG is clear in
ssk->sk_route_caps (for example after inet_sk_rebuild_header() clears
sk_route_caps on a transient route failure), the tail skb gets dfrag->ubuf
attached without SKBFL_PURE_ZEROCOPY.  If sk_setup_caps() then restores
NETIF_F_SG before the next mptcp_sendmsg_frag() appends another slice from
the same dfrag->ubuf, the tail skb is reused, zc evaluates true so
tcp_wmem_schedule() is skipped, and zc is then overwritten with
skb_zcopy_pure(skb) (still false), calling sk_mem_charge(ssk, copy) on
unscheduled bytes and driving ssk->sk_forward_alloc negative.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796798997.gi=
t.tanggeliang@kylinos.cn?part=3D8
