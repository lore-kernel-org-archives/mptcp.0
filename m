Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156053;
	b=380m7EpfiEFUr22hOoynj5a/k8N3+QCLpZtfAjmElzyLq2bgF4txL5vvvwp5f4mIfWZ9
	 GXLvclLVm+g5HKuba7Nms2PZqdbkn60UezHuMUcyDsZbM27Efa1KHdTiQNUw7CjcJK7o3
	 if3KH1IcxnX3Qqf/nit90PsMMirg1Tvmy+bxb+T/3yUbFw7refI+PV4pR0cYk5HEF5ROj
	 721E3J4mCTvceJ9QeN0q0yFar3VUO8i6WJjsfrplXwwt89d+ZZ3xogVapAc3ShIexVziv
	 2KKAQuc6WqSP4i4LqRP/uHPj7WqrFV8ocL7n5qyVaNTmzf0wHvlSjc5ifYJ4rDqgMPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156053;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PMBSfqhL4L6kKAl3mu+2dxMh4C1AZCl3kzQlDGfb92A=;
	b=m+DttpgJudRbXc+kzS+5/oiBVzerDz+yAqT0LXpWtKPeAkyf8/ClpmlVdo9FjM+dXz/+
	 L2ibcVbvAT7+s56LQD5kF170BX213QO9j4xZcuEdw42kodlLprM9+G6U3Giamo2pje08y
	 kItjO96FAjBelOo7nNdMegqhMxtlO2m5uLrkMPTupeH9Iq6zv7gukOwTh2T+CSbg+suw0
	 WkWIto9rfz7ndh7Z9QqpYpV8We+XteXZT/AXzKAo6JEYhuzPsxYVx7MOMfj5raW5DHupP
	 Hus5baqy/MUu6rrw3ws09991C+mpgRWjfPrWM609YzRGY4u3bFXO/PAp9Bjavv+pwcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fE9o6eFC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56679606A33C
	for <mptcp@lists.linux.dev>; Tue,  1 Dec 2026 20:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fE9o6eFC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E952D1F0280B;
	Tue,  1 Dec 2026 20:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156053;
	bh=PMBSfqhL4L6kKAl3mu+2dxMh4C1AZCl3kzQlDGfb92A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fE9o6eFC3AiGgjXaI817R8GXwqPCsCr5rEg2pr+uEtxvBcdZrKSAMK3EcUsXvBt9G
	 yuYCmBFusrv68GKRXboXXt5kspbIzBwEOHzWsrCne0u1Clu9ijHNX40QlX5TPe5vr+
	 5ZiQk7tQkUjDGnuO66+wZw/IZxLnAV2g6ewlBBI9CF+DGZDs1xqAPdCWJI6etZUiT8
	 yBB/gLa7EXiCcSVpvcBriOyZdqqmC5vkHwBmpH52ch19V5oXozAP2BbxyjpPZYVAyC
	 JuNHloC74poVmzDxdJp7WpEb4+tHcpaAAJr3jdqGbXR1FzEk78Oya8/P4qHwla8J7K
	 GAfTwwfrW2jWw==
Subject:
 Re: [PATCH mptcp-next v12 7/7] selftests: mptcp: cover msg_zerocopy test
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, tanggeliang@kylinos.cn, kuba@kernel.org
Date: Tue, 01 Dec 2026 20:14:12 +0000
Message-ID: <179615605250.3143.16134739929951769895@kernel.org>
In-Reply-To: <7e7e09aa0c307412e516ac35cadbe403c99d7a95.1796019473.git.tanggeliang@kylinos.cn>
References: <7e7e09aa0c307412e516ac35cadbe403c99d7a95.1796019473.git.tanggeliang@kylinos.cn>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says the new wrapper
  tools/testing/selftests/net/mptcp/msg_zerocopy.sh "checks for MPTCP…
- [Medium] mptcp: unscheduled sk_mem_charge() without SG in
  mptcp_sendmsg_frag()
- [Low] tools/testing/selftests/net/mptcp/msg_zerocopy.sh runs
  ../msg_zerocopy.sh with no arguments under run_kselftest, so the MPTCP…
- [Low] The commit author is "Geliang Tang <geliang@kernel.org>", but the
  only Signed-off-by is "Geliang Tang <tanggeliang@kylinos.cn>".

--

selftests: mptcp: cover msg_zerocopy test

This commit adds a wrapper script to the MPTCP selftest directory. The
wrapper runs the existing net/msg_zerocopy.sh after checking that MPTCP
is available. It also updates the Makefile to build msg_zerocopy from
../msg_zerocopy.c and install ../msg_zerocopy.sh via TEST_INCLUDES, and
adds CONFIG_DUMMY=y to the mptcp config.

> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the author address is geliang@kernel.org and the
only Signed-off-by address is tanggeliang@kylinos.cn. checkpatch.pl
reports this as FROM_SIGN_OFF_MISMATCH.

Could a sign-off for geliang@kernel.org be added, or the From: address
changed to match? The other commits in the series seem to have the same
mismatch.

[ ... ]

> diff --git a/tools/testing/selftests/net/mptcp/msg_zerocopy.sh b/tools/testing/selftests/net/mptcp/msg_zerocopy.sh
> new file mode 100755
> index 0000000000000..118fff27dc5cd
> --- /dev/null
> +++ b/tools/testing/selftests/net/mptcp/msg_zerocopy.sh
> @@ -0,0 +1,8 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +
> +. "$(dirname "${0}")/mptcp_lib.sh"
> +
> +mptcp_lib_check_mptcp
> +
> +exec "$(dirname "${0}")/../msg_zerocopy.sh" "$@"

[Severity: Medium]
This problem is in the earlier patch that adds MPTCP zerocopy support,
not in this test. This test is what exercises that code, so I am
raising it here.

In mptcp_sendmsg_frag(), tcp_wmem_schedule(ssk, copy) is skipped
whenever dfrag->ubuf is set. dfrag->page is then attached to the
subflow skb unconditionally, and skb_zcopy_set() is called. However,
SKBFL_PURE_ZEROCOPY and zc = true are only set when ssk->sk_route_caps
has NETIF_F_SG.

Suppose the subflow is routed over a device without NETIF_F_SG. Then
zc stays false, and the later zc = skb_zcopy_pure(skb) is also false.
The tail of the function then does sk_mem_charge(ssk, copy) for bytes
that were never scheduled.

Wouldn't that let an unprivileged sender using SO_ZEROCOPY and
MSG_ZEROCOPY drive ssk->sk_forward_alloc negative?

It also seems to defeat coalescing on such a subflow. On the next call,
this check is true:

	if (skb_zcopy_pure(skb) != !!dfrag->ubuf || ...)

The tail skb is not marked pure zerocopy, but dfrag->ubuf is set. So
every fragment goes to alloc_skb and gets its own skb.

What is the intended behaviour when the subflow lacks SG? One option is
to schedule memory with tcp_wmem_schedule() as the copy path does.
Another is to decouple the pure zerocopy marking and accounting from
NETIF_F_SG, since the user page is attached either way.

As far as I can tell, net/msg_zerocopy.sh runs over veth, which
advertises SG, so this test would not hit the non-SG case. Would it
make sense to add a variant that turns sg off on the veth pair?

[Severity: Medium]
The commit message says the wrapper "checks for MPTCP zerocopy support
before executing" the net script. Is that accurate?

mptcp_lib_check_mptcp() only checks that /proc/sys/net/mptcp/enabled
exists:

tools/testing/selftests/net/mptcp/mptcp_lib.sh:mptcp_lib_check_mptcp() {
	if ! mptcp_lib_has_file "/proc/sys/net/mptcp/enabled"; then
		mptcp_lib_pr_skip "MPTCP support is not available"
		exit ${KSFT_SKIP}
	fi
}

The actual MPTCP plus SO_ZEROCOPY check is in the no-argument branch of
net/msg_zerocopy.sh:

	if ${BIN} -4 -t 1 check && ${BIN} -4 -t 1 -z check; then
		$0 4 mptcp -t 1 || ret=1
	else
		echo "SKIP: MPTCP IPv4 tests (not supported)"
	fi

check_mptcp_support() in msg_zerocopy.c calls exit(1) when
socket(IPPROTO_MPTCP) or setsockopt(SO_ZEROCOPY) fails. The else branch
only prints SKIP and leaves ret at 0. The IPv6 block works the same way.

Suppose MPTCP sockets don't support SO_ZEROCOPY on the running kernel.
That can happen with newer selftests on an older or stable kernel, or
after a regression that brings back -EOPNOTSUPP. In that case, wouldn't
this wrapper exit 0 and be reported as ok, even though no MPTCP traffic
was sent?

It never returns KSFT_SKIP. It also skips
mptcp_lib_fail_if_expected_feature(), so setting
SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES cannot turn a missing feature
into a failure.

A smaller point: the commit message says ../msg_zerocopy.sh is added to
TEST_INCLUDES "for out-of-tree builds". In lib.mk, INSTALL_INCLUDES uses
TEST_INCLUDES to install files from other selftest directories. Could
the wording be updated?

[Severity: Low]
run_kselftest calls this wrapper with no arguments, so
net/msg_zerocopy.sh takes its automated branch:

	$0 4 tcp -t 1 || ret=1
	$0 6 tcp -t 1 || ret=1
	$0 4 udp -t 1 || ret=1
	$0 6 udp -t 1 || ret=1

Doesn't that make the MPTCP suite run all the TCP and UDP zerocopy
cases before the MPTCP ones, including the UDP tx-only test over
dummy0?

net/msg_zerocopy.sh is already in TEST_PROGS for the net collection, so
a full kselftest run would run these cases twice. A TCP or UDP failure
would also be reported as an MPTCP selftest failure.

The CONFIG_DUMMY=y added to the mptcp config looks like it is only
needed for the UDP tx-only test. do_test() returns early for tcp and
mptcp before it reaches the dummy0 part.

Would it match the stated goal better if the wrapper ran only the MPTCP
modes? For example, it could run "../msg_zerocopy.sh 4 mptcp -t 1" and
"../msg_zerocopy.sh 6 mptcp -t 1" after an MPTCP-style feature check.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796019473.git.tanggeliang%40kylinos.cn
