Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634731;
	b=amfKz5GhuBaWHu7n8RGJPOXYbg2QfLT9ycJBIw3jUGK5V9D1A4Ya3b6eHjLbO/0xx5fw
	 Nsuc2pGBJvS1gFVud70WhRlQ8B2x1nHKgtesqrNJQ7cukJFzF53BqN5by5jmr4pWupo8q
	 0C4AQEseSX7FyI6v7tE7ld2xuDkGXOZH9I/Ax4JTB4jrP9sZ7zsKNyQki9Aj79nh6w6od
	 a0WCl4mRFPelaivKEu/co3goXK4HA5aHw3EInFb8S84BdQMOaIVBP50Q+Djiqx3f79uWN
	 PprpccqW/w7ViGOi+wF0r8xc4TPfM9E5lkZ+K0611kVXH/sLRGlrFFYTdyuFDP7ta3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634731;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HAygFi6zUCQMibR4PjJp/OnFgRn0t/eFxnIb0LbN9KA=;
	b=LvGPRq0fwhzznMo5E0B+mesaWX1kPuX8RAzr5WxL5M/uK5YqocYKtYNj8Hn7a6BZaRek
	 DJ9bCqqpwau65vNcIYSR339lTNXrTvmpS6gxP2cF/rK0b6QJkPo6kvN+DU2WkWCQZgMEz
	 ePJeAMXGGz24T/VWjMhPKkWE7mlprRNIFS9ZImByCdfZ2kNxZ9l+OxqhQRYjDJxTX7ZZ6
	 FAuJ13yJWPo4wuCDheQuA9OEmUj7Hu4lMGMvNI/CxYLOBbFgyG730o7B93Y9DBkw+1afp
	 ZketDFR+MPBC+tN8SOcVqzF1zhJ5yJvZV7Wdd/BhIXta587WPN1vgopSPnHZWumTVzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkqRQxri;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7AA606A683
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 12:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkqRQxri
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09B6A1F000DB;
	Wed, 30 Dec 2026 12:45:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634730;
	bh=HAygFi6zUCQMibR4PjJp/OnFgRn0t/eFxnIb0LbN9KA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HkqRQxriuv4UTf8djgMLzbHX6kRsxLFxlZQGY7qrRS95nMQZaeeX9KNBgleO0l0Lx
	 XSEPFPjhwepcMDsALFkMndvCsk0SkBKR2b6V1+ZJaNuMaob1A5I/rWZXw8NUB9bHwV
	 z20+XD1DARqtnNh53S/sJWF5aHWnsQkSkq/NNp/PpbjoKxkRAzpLNVfJNvmKXtPnuG
	 pzPVcWQmF9BVX/DInDdmcuE3Im0qkPEMW45ECT/4UitJ7FrxyZ/sPycvw1pYaOwzwQ
	 EemtS0ortjfaEPgQbxIp6qy1S/tICGK3z6TufrWivWnk6B+yISkivmEVEGX4nwgPMK
	 SjlbHDUPnB++g==
Subject:
 Re: [PATCH mptcp-net v4 03/19] tcp: ulp: deny espintcp on a former listener
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Wed, 30 Dec 2026 12:45:29 +0000
Message-ID: <179863472949.3131.12466176714701163526@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-3-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-3-de3bfa0879d9@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: the race between a lockless listener
  clone and espintcp initialisation is still reachable through a socket…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the patch
  adds another way to reach it.

--

tcp: ulp: deny espintcp on a former listener

This commit refuses a ULP without a clone callback on a socket whose
unhashed_state is TCP_LISTEN, in addition to sockets currently in TCP_LISTEN.
The goal is to stop espintcp from being attached to a listener that was shut
down while it is still being cloned without its lock.

> diff --git a/net/ipv4/tcp_ulp.c b/net/ipv4/tcp_ulp.c
> index 8bc0ec5b8a83b..3c9f4fefca128 100644
> --- a/net/ipv4/tcp_ulp.c
> +++ b/net/ipv4/tcp_ulp.c
> @@ -144,8 +144,10 @@ static int __tcp_set_ulp(struct sock *sk, const struct tcp_ulp_ops *ulp_ops)
>  	if (sk->sk_socket)
>  		clear_bit(SOCK_SUPPORT_ZC, &sk->sk_socket->flags);

[Severity: Medium]
This is a pre-existing issue, but should SOCK_SUPPORT_ZC only be cleared once
the ULP has been accepted?

In __tcp_set_ulp() in net/ipv4/tcp_ulp.c, the bit is cleared before the checks
that can still refuse the ULP, and the error path does not restore it:

out_err:
	module_put(ulp_ops->owner);
	return err;

The new unhashed_state condition adds another way to get there:

    listen()
    shutdown()
        inet_unhash() sets unhashed_state = TCP_LISTEN
    setsockopt(TCP_ULP, "espintcp")
        clear_bit(SOCK_SUPPORT_ZC)
        returns -ENOTCONN, no ULP attached
    listen() succeeds again

__inet_accept() in net/ipv4/af_inet.c only sets the bit on an accepted socket
if the listening socket has it:

	if (test_bit(SOCK_SUPPORT_ZC, &sock->flags))
		set_bit(SOCK_SUPPORT_ZC, &newsock->flags);

Would io_sendmsg_zc() in io_uring/net.c then return -EOPNOTSUPP on every
connection accepted later, even though these are plain TCP sockets?

The notes below the changelog mention this behaviour, and a separate patch for
mptcp-next: "tcp: ulp: keep zerocopy after a refused ULP".

>  
> +	/* a former listener might still be being cloned, without its lock */
>  	err = -ENOTCONN;
> -	if (!ulp_ops->clone && sk->sk_state == TCP_LISTEN)
> +	if (!ulp_ops->clone &&
> +	    (sk->sk_state == TCP_LISTEN || icsk->unhashed_state == TCP_LISTEN))
>  		goto out_err;

[Severity: High]
Can the same race still be reached through a socket that is only briefly a
listener, when its unhashed_state holds an old ehash state?

A socket that was connected, then disconnected with connect(AF_UNSPEC), has
unhashed_state set to e.g. TCP_ESTABLISHED. If listen() is then called on it,
inet_csk_listen_start() in net/ipv4/inet_connection_sock.c publishes
TCP_LISTEN before the transition is refused:

	inet_sk_state_store(sk, TCP_LISTEN);
	err = sk->sk_prot->get_port(sk, inet->inet_num);
	if (!err) {
		...
		err = sk->sk_prot->hash(sk);

The refusal only comes later, from inet_hash() in net/ipv4/inet_hashtables.c:

	if (unlikely(inet_csk(sk)->unhashed_state &&
		     inet_csk(sk)->unhashed_state != TCP_LISTEN))
		return -EINVAL;

The state then goes back to TCP_CLOSE, and unhashed_state is not modified.

With server Fast Open enabled, could this sequence happen?

CPU0
tcp_v4_rcv()
    finds sk in the ehash for a SYN, takes a reference

CPU1
connect(AF_UNSPEC)
    unhashed_state = TCP_ESTABLISHED
listen()
    inet_csk_listen_start()
        sk_state = TCP_LISTEN

CPU0
    sees sk->sk_state == TCP_LISTEN
    tcp_v4_do_rcv(), without the socket lock
        tcp_conn_request()
            tcp_try_fastopen()
                tcp_v4_syn_recv_sock()
                    inet_csk_clone_lock()

CPU1
        inet_hash() returns -EINVAL
        sk_state = TCP_CLOSE
setsockopt(TCP_ULP, "espintcp")
    neither state is TCP_LISTEN, so the ULP is accepted
    espintcp_init_sk() runs while CPU0 is still cloning sk

inet_csk_listen_stop() drains the accept queue on the listen() error path, but
it doesn't appear to wait for a clone in progress.

A request socket created during one such transient listen(), and completed by
an ACK through tcp_check_req() during another one, looks like a second route
that does not need Fast Open.

Would this lead to the two failures described in the commit message? Those are
the NULL clone call in inet_clone_ulp(), or a child inheriting icsk_ulp_data
and espintcp_destruct() without the ops, then freeing the context still used
by the parent.

This comes from reading the code and has not been reproduced. The window looks
narrow, but no lock, grace period or state check seems to exclude it.

Could inet_csk_listen_start() refuse a socket with a non-zero unhashed_state
other than TCP_LISTEN before calling inet_sk_state_store(sk, TCP_LISTEN)?
tcp_v4_connect() already has a similar early check for the opposite
transition.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9%40kernel.org
