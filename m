Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860327;
	b=hq+OdlxzU5h0zGkTZG4bDWlbPlcmlCK3+OALwgaUhWtsgIOTBVmaGKf3uu2hjfnYIvLB
	 8gNHaasQ91Oh9xhkNTdc7oQxthxp53IdQPdKAc2x+wDmpCTA+eni8Nb2ikE7GqAaewCMV
	 TEIQqF69/WCAkY8wsr/RC2kD9hYbGe5mXp5IzAUgo31xA1531dInoJIPfJQTx2UW+YYZT
	 GbjxX8v4TGtr7dbeos1w+ra20k7mWS39t64uEq44veKO94Npph/t+vlbZGyGj+hlx4w9d
	 VFL6FKF5cuBRmypdjjFmJ+++nL5UghDm9iQ4g+Xgy00JCf7HWuY+jrsv/ops0E4FUNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860327;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=p5PrajPltM2wHdAsF73iEKXyELdhDObeq9al/aqNF7c=;
	b=DT2hQPkYgsbYyIwnnBs40cd0vETMED5QfZqE0JGFxo/MOKe1vD/+rDidVyotKak7vZ2L
	 Y8EuQKHM+Yo6QrgygxPaKfHkti40k1lC4GevmFlNV7Z+TNfrMA66xBg1PQLu8pMpmXpps
	 q8O4tZh0s8wWZBy68XHE/rwdbHS4SbRfjcXWe87Gl4+o/L6UxJC3XtTkklcjuFGw0qNrh
	 0PEV/Rvcerlj8DPx6Wpm2/s4Wn97i0k7xxWqyfrOaGb00KBtwyv5kF6NfjfYukucixA6t
	 hYihw2kAMH1dkocgtj8Eju+wYe6Rb73BrGOHLI+ZuBdI8otSbnxsGjRbmEqELSnQ2Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3butyw7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE450606A68E
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 13:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3butyw7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40F341F000DE;
	Mon, 21 Dec 2026 13:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860327;
	bh=p5PrajPltM2wHdAsF73iEKXyELdhDObeq9al/aqNF7c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=U3butyw78XPkeNieTLUqW0yxrKrA1CaBIkifhfVBI1mzRtANLLcyNXQtv4z2B2vOc
	 P6t9B5WU72hsrW51rdzvp2fX8Oea4OWo3sOm+qul1fKS+7i8+UMO0iugGiY1Lhs7yA
	 i4Si+KFzTUFP+DZe906maWcoFgeHV6+j4iuvFa0A0RmUL7iEk0irb7ba0zKxlnRNBP
	 GjbJqjskE3gC+SScC3HmOtz7WNZYVGEEya/O/DnewdBLlFl+fBWSGOwHTc5jVkyM6K
	 yPXhNkvWFTNk1L4eQGjddubkfb29xBrU5CUb+4kGSHL19cBejPrzwoNJ1hWcQBP5Uk
	 nHeEcCFPsTzOA==
Subject: Re: [PATCH v17 5/6] selftests: net: msg_zerocopy: add MPTCP support
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Mon, 21 Dec 2026 13:38:46 +0000
Message-ID: <179786032684.3145.15678289861563039883@kernel.org>
In-Reply-To: <6af8191fee4eb6f2395eeb354160abfbc4ca42ca.1797725557.git.geliang@kernel.org>
References: <6af8191fee4eb6f2395eeb354160abfbc4ca42ca.1797725557.git.geliang@kernel.org>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] mptcp_poll() (net/mptcp/protocol.c:5051-5052) sets EPOLLERR only
  when sk->sk_err is set.
- [Medium] The new MPTCP zerocopy rounds cannot fail when completions go
  missing, and they never check that a real zero-copy send happened.
- [Medium] The new 'sg off' round in msg_zerocopy.sh never reaches the
  non-SG fallback path that the commit message says it covers.
- [Low] In msg_zerocopy.sh's no-argument default suite, an MPTCP sub-run
  that exits 4 (skip) is treated as success.
- [Low] Two comments in msg_zerocopy.sh no longer match what the script
  does.
- [Low] check_mptcp_support() in msg_zerocopy.c exits with KSFT_SKIP only
  for EPROTONOSUPPORT, EAFNOSUPPORT or ENOPROTOOPT.
- [Low] selftests: net: check_mptcp_support() silently exits on
  unexpected errors
- [Low] selftests: net: msg_zerocopy.sh hardcodes skip exit code 4
  instead of lib.sh

--

selftests: net: msg_zerocopy: add MPTCP support

This patch adds an "mptcp" mode to the msg_zerocopy selftest and a "check"
mode that probes for MPTCP socket and SO_ZEROCOPY support. It also runs the
IPv4 and IPv6 MPTCP tests in the default suite. TCP and MPTCP also get an
extra zerocopy round with SG disabled on the veth pair.

> diff --git a/tools/testing/selftests/net/msg_zerocopy.c b/tools/testing/selftests/net/msg_zerocopy.c
> index 1d5d3c4e7e872..49e864765754b 100644
> --- a/tools/testing/selftests/net/msg_zerocopy.c
> +++ b/tools/testing/selftests/net/msg_zerocopy.c

[ ... ]

> @@ -798,6 +805,32 @@ static void parse_opts(int argc, char **argv)
>  		usage(argv[0]);
>  }
>  
> +static void check_mptcp_support(int family, bool zerocopy)
> +{
> +	int fd = socket(family, SOCK_STREAM, IPPROTO_MPTCP);
> +	int val = 1;
> +	int err;
> +
> +	if (fd == -1) {
> +		if (errno == EPROTONOSUPPORT || errno == EAFNOSUPPORT ||
> +		    errno == ENOPROTOOPT)
> +			exit(KSFT_SKIP);
> +		exit(1);
> +	}

[Severity: Low]
The rest of msg_zerocopy.c reports unexpected syscall failures with
error(1, errno, ...), so the failing call and its strerror() text end
up in the log. Here both the socket() and the setsockopt(SO_ZEROCOPY)
failure paths end in a bare exit(1) and print nothing.

msg_zerocopy.sh then prints only "FAIL: MPTCP IPv4 probe error (1)",
or the SO_ZEROCOPY variant. From a CI log you cannot tell which call
failed or with what errno. The setsockopt() path even saves errno into
err before close(), but then throws it away.

The commit message says exit 1 is there so that real failures are not
masked as skips. Shouldn't those failures also say what went wrong?
Something like error(1, errno, "socket") in the first branch, and
error(1, err, "setsockopt SO_ZEROCOPY") after close(fd) in the second,
would keep the same exit status and match the rest of the file.

[Severity: Low]
What happens here on kernels that predate MPTCP? IPPROTO_MAX is 256 there,
and inet_create() rejects protocol 262 with EINVAL:

net/ipv4/af_inet.c:inet_create() {
    ...
	if (protocol < 0 || protocol >= IPPROTO_MAX)
		return -EINVAL;
    ...
}

inet6_create() has the same check.

EINVAL isn't in the skip list, so the probe exits 1. Then msg_zerocopy.sh
prints "FAIL: MPTCP IPv4 probe error (1)" and the default suite sets ret=1.

Should EINVAL also map to KSFT_SKIP here? The fallback IPPROTO_MPTCP define
suggests older environments are meant to be handled.
Documentation/dev-tools/kselftest.rst also asks selftests to skip
gracefully on older kernels.

[ ... ]

> @@ -820,6 +853,10 @@ int main(int argc, char **argv)
>  		do_test(cfg_family, SOCK_DGRAM, 0);
>  	else if (!strcmp(cfg_test, "rds"))
>  		do_test(PF_RDS, SOCK_SEQPACKET, 0);
> +	else if (!strcmp(cfg_test, "check"))
> +		check_mptcp_support(cfg_family, cfg_zerocopy);
> +	else if (!strcmp(cfg_test, "mptcp"))
> +		do_test(cfg_family, SOCK_STREAM, IPPROTO_MPTCP);

[Severity: High]
In this new mode, do_recv_remaining_completions() waits for completions
on POLLERR:

	if (do_poll(fd, domain == PF_RDS ? POLLIN : POLLERR))
		do_recv_completions(fd, domain);

Does mptcp_poll() ever report EPOLLERR for a pending zerocopy notification?
It only looks at sk_err:

net/mptcp/protocol.c:mptcp_poll() {
    ...
	if (READ_ONCE(sk->sk_err))
		mask |= EPOLLERR;

	return mask;
}

tcp_poll() also checks the error queue:

net/ipv4/tcp.c:tcp_poll() {
    ...
	if (READ_ONCE(sk->sk_err) ||
	    !skb_queue_empty_lockless(&sk->sk_error_queue))
		mask |= EPOLLERR;
    ...
}

mptcp_sendmsg() binds the ubuf to the msk with msg_zerocopy_realloc(sk,
...). __msg_zerocopy_callback() then queues the notification on the msk
sk_error_queue with ee_errno 0. It calls sk_error_report() but never sets
sk_err. The waiter wakes up, but mptcp_poll() returns a mask without
EPOLLERR.

Documentation/networking/msg_zerocopy.rst says the poll call "will set
POLLERR in its output flags" when a notification is outstanding. Wouldn't
an application on an MPTCP socket that calls poll(&pfd, 1, -1) before
recvmsg(MSG_ERRQUEUE) block forever?

In this test, do_poll() would time out on every iteration. Any completions
still outstanding after the send loop are never read or checked against
-Z. The run then ends with only a "missing notifications" message and
still passes.

Should mptcp_poll() also check sk_error_queue before this mode is added?

> diff --git a/tools/testing/selftests/net/msg_zerocopy.sh b/tools/testing/selftests/net/msg_zerocopy.sh
> index 28178a38a4e7b..7ad9ae177b7b8 100755
> --- a/tools/testing/selftests/net/msg_zerocopy.sh
> +++ b/tools/testing/selftests/net/msg_zerocopy.sh
> @@ -32,13 +32,21 @@ if [[ "$#" -eq "0" ]]; then
>  	$0 4 udp -t 1 || ret=1
>  	$0 6 udp -t 1 || ret=1
>  
> +	rc=0
> +	$0 4 mptcp -t 1 || rc=$?
> +	[[ "${rc}" == "0" || "${rc}" == "4" ]] || ret=1
> +
> +	rc=0
> +	$0 6 mptcp -t 1 || rc=$?
> +	[[ "${rc}" == "0" || "${rc}" == "4" ]] || ret=1
> +
>  	[[ "$ret" == "0" ]] && echo "OK. All tests passed"
>  	exit $ret

[Severity: Low]
This isn't a bug, but the C side of this patch includes ../kselftest.h
and uses KSFT_SKIP, while the shell side uses a literal 4 in six
places. Two are in the default suite checks and four are in the two
probe blocks, which compare against 4 and then exit 4.

tools/testing/selftests/net/lib.sh already defines ksft_skip=4, and
most scripts under tools/testing/selftests/net/ use it rather than a
bare number. Could this script source lib.sh and use $ksft_skip
instead?

If sourcing lib.sh is awkward because msg_zerocopy.sh runs under
set -e, a named readonly constant at the top of the script would at
least keep the value in one place.

[Severity: Low]
When an MPTCP sub-run exits 4, ret stays 0. The default suite then prints
"OK. All tests passed" and exits 0.

The commit message says:

  The default suite treats exit 4 as a skip and any other failure as an
  error.

Is the skip passed on anywhere? On a kernel without MPTCP, or without
MPTCP SO_ZEROCOPY support, the kselftest runner sees a plain pass.

Should the script exit with KSFT_SKIP, or at least not print "All tests
passed", when the MPTCP runs were skipped?

[ ... ]

> @@ -143,8 +175,8 @@ do_test() {
>  		-S "${SADDR}" -D "${DADDR}" ${ARGS} "${TXMODE}" -Z 0 || ret=1
>  	wait
>  
> -	# next test is unconnected tx to dummy0, cannot exercise with tcp
> -	[[ "${TXMODE}" == "tcp" ]] && return
> +	# next test is unconnected tx to dummy0, cannot exercise with tcp/mptcp
> +	[[ "${TXMODE}" == "tcp" || "${TXMODE}" == "mptcp" ]] && return

[Severity: Medium]
Every MPTCP round now returns here, before the tx-only round. That round is
the only one that passes -Z 1. The remaining tx-rx rounds pass -Z 0, which
only checks completions that actually arrive.

Missing completions aren't fatal either. do_recv_remaining_completions()
only prints a message and never sets exitcode:

	if (completions < expected_completions)
		fprintf(stderr, "missing notifications: %lu < %lu\n",
			completions, expected_completions);

Suppose SO_ZEROCOPY is accepted on the msk but MSG_ZEROCOPY is dropped
later, as in mptcp_sendmsg():

	if (!sock_flag(sk, SOCK_ZEROCOPY))
		msg->msg_flags &= ~MSG_ZEROCOPY;

Then no completions arrive, the tx process exits 0, and the suite reports
OK.

Can the mptcp rounds catch the regression that the earlier patch in this
series, "mptcp: handle SO_ZEROCOPY in setsockopt", says it fixes? Would it
make sense to treat missing notifications as a failure, at least in mptcp
mode?

[ ... ]

> @@ -158,4 +190,14 @@ do_test() {
>  do_test "${EXTRA_ARGS}"
>  do_test "-z ${EXTRA_ARGS}"
>  
> +if [[ "${TXMODE}" == "tcp" || "${TXMODE}" == "mptcp" ]]; then
> +	if ip netns exec "${NS1}" ethtool -K "${DEV}" sg off 2>/dev/null &&
> +	   ip netns exec "${NS2}" ethtool -K "${DEV}" sg off 2>/dev/null; then
> +		echo -e "\nipv${IP} ${TXMODE} sg off\n"
> +		do_test "-z ${EXTRA_ARGS}"

[Severity: Medium]
Does this round reach the non-SG fallback path described in the commit
message?

  After the normal rounds, TCP and MPTCP run an extra zerocopy round with
  SG turned off on the veth pair to cover the non-SG fallback path.

ethtool -K sg off only clears NETIF_F_SG in dev->features. For TCP
sockets, including MPTCP subflows, sk_setup_caps() forces GSO and then sets
SG in sk_route_caps unconditionally:

net/core/sock.c:sk_setup_caps() {
    ...
		} else {
			sk->sk_route_caps |= NETIF_F_SG | NETIF_F_HW_CSUM;
    ...
}

The only exceptions are an xfrm dst header_len and sk_gso_disabled.
Neither applies to this veth setup. That means zc in mptcp_sendmsg_frag()
would always be true:

	zc = dfrag->ubuf && (ssk->sk_route_caps & NETIF_F_SG);

The copy fallback would never run, and the same goes for the TCP SG check.

This round also reuses the tx-rx -Z 0 expectation from the earlier -z
round, so it can't show that a different path ran. Does it add any
coverage beyond the second do_test call?

[Severity: Low]
This isn't a bug, but the header comment of msg_zerocopy.sh still says:

# Run twice: once without and once with zerocopy

The hint above do_test() also still reads:

# Optionally disable sg or csum offload to test edge cases
# ip netns exec "${NS1}" ethtool -K "${DEV}" sg off

With this change, tcp and mptcp always run a third zerocopy round with SG
disabled on both veth ends. Should these comments be updated?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797725557.git.geliang%40kernel.org
