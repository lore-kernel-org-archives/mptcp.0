Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943380;
	b=Bm5dANbtvw34Gi7elA1/fRLIG+sCmF1o9tDKh6hKTkr7thg8zzinHV0veQgjtsYMW1C4
	 5mh2022cQfsp9epSqTrwaV3ouBbcUNqoQ1ZA7LBykQgnAPPzRQugmhwxDevdw87WLrNTb
	 OMU7x1rxNzk+G8voO5yAPzHR9zuAnOkt55sBPUiiIdKie5NYm4OKXttI3u5U4adHuEyIj
	 Qanosn3l01ZlHlb/loNjUPDJ1kB8BoEW/nq0Sp9dDJGyo3vyIOMWedC16GmpEEog7jA1R
	 aiZgwH4XO0etilYK2pY4dJOoMiyQJGNoFpyzFPr43InWh3IZb+otemBFLz6Tp9J6hqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943380;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cLry8neKVobiQr1VyzIRaGkFkXMfLManrTHVvDomx4g=;
	b=lJ+162m9jBf9dc6rMdbWUMLa2fdWMPrRDfJ7V4kqds/11EVGy/bmRqAMejm92JCrunln
	 xXP1Z5+1gckwpbOjW12yLZtT5VrMZzW2b7tsYE9KaD5U4CY5ETrrq3w0j444886hH/+4F
	 VIgoOfPFZUzNgz9aOKqPwF66DBpZM5hT4oTyH7nbl4GNa6SldrdsPYnfLbM/0YHzDoDnX
	 M6tPywMyzTLee74B+HGYeCj8eE3HBCg+cAgl6eN+85dsH+TPwsZSWJMLN2aTbhOxdeF7e
	 OSzmtzFbj+I06KRG+wGZzgRsCUaIaXyWm80qnaL4Y88a8FCsxKCPlJZx4s71f+fTAmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfeMr7PW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B911606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 22:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfeMr7PW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6E331F00A10;
	Thu, 10 Dec 2026 22:56:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943380;
	bh=cLry8neKVobiQr1VyzIRaGkFkXMfLManrTHVvDomx4g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QfeMr7PWUUykuqoXVSOrjbwLAF+IV+WymRH2JXluqrfdzR4Rfu+RS2GMMIG3gZm5A
	 yyRtAx/vpes6ResCZfp0GND8F0SnvLM7OGnJDIpu1eJlygspjKhQAPWiSSeZFvapmH
	 BSl6trfPRxgQBWZCLXFcTqn2fdZf2PAap2ElpseF4EFqJQxCqy6wPpQHb0uEJbx9SF
	 aPQDQj3LGwcuVxNJmZ459xbs4J4j6YxeXCHEq4YjpqAgB5zHm8yW9FGfjhpyHDYicp
	 WVVO0qrbMlsyL3VJk87NIaS/qaXPSgw/PERqe1ELn6FE2CxwbPTfTu8iPjCYkat1sn
	 PLa0nb/mJMZSA==
Subject: Re: [PATCH mptcp-next v14 08/11] selftests: net: msg_zerocopy: add
 MPTCP support
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Thu, 10 Dec 2026 22:56:19 +0000
Message-ID: <179694337934.3145.17837052973292959462@kernel.org>
In-Reply-To: <da86b920ffe6107b07f5970022d749982fc28982.1796808587.git.tanggeliang@kylinos.cn>
References: <da86b920ffe6107b07f5970022d749982fc28982.1796808587.git.tanggeliang@kylinos.cn>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new 'sg off' round does not reach the non-SG fallback path
  the commit message says it covers.
- [Low] The commit message says that when MPTCP or SO_ZEROCOPY is
  unsupported 'the default suite treats this as a skip'.
- [Low] The new SG-off round is gated on `TXMODE == tcp || TXMODE ==
  mptcp` (msg_zerocopy.sh lines 193-201), so it also changes the…
- [Low] In check_mptcp_support()
  (tools/testing/selftests/net/msg_zerocopy.c), when setsockopt(fd,…
- [Low] Authorship and sign-off do not match.

--

selftests: net: msg_zerocopy: add MPTCP support

This patch adds an "mptcp" test mode and a "check" probe mode to the
msg_zerocopy selftest. The default suite now runs the IPv4 and IPv6 MPTCP
tests and skips them when MPTCP or SO_ZEROCOPY is unsupported. It also adds
an extra zerocopy round with SG disabled on the veth pair for tcp and mptcp.

> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
The commit author is Geliang Tang <geliang@kernel.org>, but the only
Signed-off-by uses <tanggeliang@kylinos.cn>. checkpatch reports this as a
From/Signed-off-by email address mismatch.

Could a Signed-off-by that matches the author address be added, or the
author changed to match the existing sign-off?

> diff --git a/tools/testing/selftests/net/msg_zerocopy.c b/tools/testing/selftests/net/msg_zerocopy.c
> index 1d5d3c4e7e872..5218e4a81c525 100644
> --- a/tools/testing/selftests/net/msg_zerocopy.c
> +++ b/tools/testing/selftests/net/msg_zerocopy.c

[ ... ]

> @@ -798,6 +803,30 @@ static void parse_opts(int argc, char **argv)
>  		usage(argv[0]);
>  }
>  
> +static void check_mptcp_support(int family, bool zerocopy)
> +{
> +	int fd = socket(family, SOCK_STREAM, IPPROTO_MPTCP);
> +	int val = 1;
> +
> +	if (fd == -1) {
> +		if (errno == EPROTONOSUPPORT || errno == EAFNOSUPPORT ||
> +		    errno == ENOPROTOOPT)
> +			exit(4);
> +		exit(1);
> +	}
> +	if (zerocopy) {
> +		if (setsockopt(fd, SOL_SOCKET, SO_ZEROCOPY,
> +			       &val, sizeof(val))) {
> +			close(fd);
> +			if (errno == EOPNOTSUPP || errno == ENOPROTOOPT)
> +				exit(4);
> +			exit(1);

[Severity: Low]
Is errno still the value set by setsockopt() at this point? close(fd) runs
between the failing setsockopt() and the errno check. That check is what
decides between exit(4) and exit(1).

On Linux, closing a socket fd normally succeeds and the libc wrappers leave
errno alone on success, so this probably doesn't trigger today. If errno were
overwritten, though, an unsupported SO_ZEROCOPY would show up in
msg_zerocopy.sh as "FAIL: MPTCP IPv${IP} SO_ZEROCOPY probe error" instead of
a skip.

The socket() failure branch above checks errno before making any other call.
Could this branch save errno before close(), or call close() after the
check?

> +		}
> +	}
> +	close(fd);
> +	exit(0);
> +}

[ ... ]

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
The commit message says:

    If MPTCP or SO_ZEROCOPY is not supported, the test exits with KSFT_SKIP
    and prints the reason. The default suite treats this as a skip, and any
    other failure as an error.

Is that accurate for the default suite? Here rc=4 is handled exactly like
rc=0. ret stays 0, the script prints "OK. All tests passed" and exits 0.

The kselftest runner then records PASS even though neither MPTCP case ran.
The skip only shows up in the SKIP: line printed by the subscript.

Should the default suite return 4 when the MPTCP cases were skipped and
nothing else failed, or should the commit message be reworded?

>  fi

[ ... ]

> @@ -158,4 +190,14 @@ do_test() {
>  do_test "${EXTRA_ARGS}"
>  do_test "-z ${EXTRA_ARGS}"
>  
> +if [[ "${TXMODE}" == "tcp" || "${TXMODE}" == "mptcp" ]]; then

[Severity: Low]
This condition also matches tcp, so every existing "msg_zerocopy.sh 4|6 tcp"
run, including the default suite, now runs ethtool -K sg off in both
namespaces plus an extra -z round.

The subject ("add MPTCP support") and the commit message only describe this
round for MPTCP. Should the change to the plain TCP test be mentioned in the
commit message, or the round limited to mptcp?

> +	if ip netns exec "${NS1}" ethtool -K "${DEV}" sg off 2>/dev/null &&
> +	   ip netns exec "${NS2}" ethtool -K "${DEV}" sg off 2>/dev/null; then
> +		echo -e "\nipv${IP} ${TXMODE} sg off\n"
> +		do_test "-z ${EXTRA_ARGS}"

[Severity: Medium]
Does this round actually reach the non-SG fallback path? The commit message
says the round runs "to cover the non-SG fallback path".

ethtool -K sg off clears NETIF_F_SG in dev->features. When the new
connection sets up its route caps, sk_setup_caps() adds the flag back for
GSO-capable TCP sockets:

net/core/sock.c:sk_setup_caps() {
    ...
	sk->sk_route_caps = dev->features;
	if (sk_is_tcp(sk)) {
		...
		sk->sk_route_caps |= NETIF_F_GSO;
		...
	}
	if (sk->sk_route_caps & NETIF_F_GSO)
		sk->sk_route_caps |= NETIF_F_GSO_SOFTWARE;
	...
	if (sk_can_gso(sk)) {
		if (dst->header_len && !xfrm_dst_offload_ok(dst)) {
			...
		} else {
			sk->sk_route_caps |= NETIF_F_SG | NETIF_F_HW_CSUM;
    ...
}

MPTCP subflows are plain TCP sockets, so they get the same caps. As a
result, this check in mptcp_sendmsg_frag() stays true:

	zc = dfrag->ubuf && (ssk->sk_route_caps & NETIF_F_SG);

The NETIF_F_SG checks on sk->sk_route_caps in tcp_sendmsg_locked() also stay
true for the tcp mode.

do_test() still uses the same -Z 0 pass criterion as the earlier -z round.
Wouldn't this round still pass if the non-SG fallback were broken?

> +	else
> +		echo "SKIP: sg off round (ethtool failed to disable SG)"
> +	fi
> +fi
> +
>  [[ "$ret" == "0" ]] && echo "OK"

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796808587.git.tanggeliang%40kylinos.cn
