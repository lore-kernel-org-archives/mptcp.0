Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089151;
	b=u3B2/Qy+AJmSFEX8nmm4mFW8WezwRGAwIdnmKy9jPY6JKjQzpdd9Vs2QRf9FLyJ+hbES
	 fdlZm6gU19f9hA5qRax+4om2yrp9Yg6p2V2kJHh20GN5ntQksYTDEWPL16SIFtNzi2FpW
	 sk9XIiPrRtVi8CfEFhZV4D6FjM77+9iDcmUrhcvFkzM8Psm1YI5BF6SqOBXBiLzA7C7eq
	 CBAhq2o9xYb++wzxT7LWBiq+brLIiwZ8L4hSV82VeDGyVVKWUIvkFO/fWxNdJL8t4nL84
	 cz+AAPua7Ro8IjrVzJ/XxB4U4Z6KLamtzaUdoPulW8fzMVVyqQYmJ16aGb/FvmNoYow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089151;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+xZB3nqcTmgtiKjlhZwS7evTeRnPwW0Hrdl2jTAB5QE=;
	b=EKWWCdsysokxS5jxOUGwDbz+vMG7Zc/mWbQi2OE/pM1v1R6OTscBh8WVdX2XpxMehG1+
	 nlVpt7A4mWgkcVivDkSRoOnnxNHVuX+iR8pfgtVpKQQnsUSoFA8hV/JBrzErJwk9lY4Gt
	 0Zg8kwuBUjGHlz/MXVmIzJXy+ewkBvyODiPD7ZgPUctPvaR5vCJIxKSOJljFYqVPxZi19
	 JDlt+0SZroAyfej1X9azBvwfpSYEgp7g3xlSN4rtkJSVc0tmjJ+YsDze2pppyOikfCZ+J
	 i68+JaCiKFIWqlL7W8g5UqZCYjT120LeEeFvc29HublALC+ciBEWvxTlbTVbWcWoC8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtmqjvLz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C724D606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 05:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtmqjvLz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 129EC1F000D9;
	Thu, 24 Dec 2026 05:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798089151;
	bh=+xZB3nqcTmgtiKjlhZwS7evTeRnPwW0Hrdl2jTAB5QE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QtmqjvLzdNZpPpo1sxdqmPcQNNXHkkLa2k4JKLiDuYh72hIMQgwtCiQSr37l7F27T
	 sXBfTbN8EO7tQ0b1QluqYHbVecg8tjsuty0vLoLKbvzCQHg+1Lw70RgzvtAG6rcWNQ
	 2h4uu289nrDfemvxgERfTCcNtwt4mEYTGxsOD29Xx+EeFdyzUGG1bIFWo4fecuda6e
	 sTgkKjA6+UCtZI8j10BOIydSUD5iDDExItnRdchmGgbpf8Sfu5nGNTEkuNgY/M6UfA
	 yEpEWkqb20wSSdyOOuO1bM94M0FTpYvjLd+APwwYin+kRYiWsua8IfULPEzpFBCITf
	 iJq7RmQXRNyBg==
Subject:
 Re: [PATCH mptcp-net 02/13] tcp: ulp: fix torn ops when cloning a listener
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, quanyeyang@proton.me, cuitao@kylinos.cn,
 kuba@kernel.org
Date: Thu, 24 Dec 2026 05:12:30 +0000
Message-ID: <179808915065.3131.12745966434689712689@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-2-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-2-1869f51c504b@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] inet_clone_ulp() can still crash when the listener's ULP changes
  during the clone, because it calls ->clone() without checking it.
- [Medium] When the re-read in inet_csk_clone_lock() returns NULL, the
  ULP is not cloned, but the child keeps is_mptcp == 1 and icsk_ulp_data…
- [Low] The backport note names the wrong commit.
- [Low] The commit message says "Only the MPTCP listeners are affected
  [...] the other ULPs cannot be used with a listener".

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but icsk_ca_ops
  has the same torn-pointer defect as icsk_ulp_ops, and it is not fixed…

--

tcp: ulp: fix torn ops when cloning a listener

This commit fixes a crash seen when a listener is closed while it is being
cloned without its lock, which could leave the child with a torn
icsk_ulp_ops pointer. inet_csk_clone_lock() now reads the pointer again from
the listener with READ_ONCE(), paired with a WRITE_ONCE() in
tcp_cleanup_ulp().

> Only the MPTCP listeners are affected, even with plain TCP clients: the
> other ULPs cannot be used with a listener. The previous commit handles
> the case where the ULP has already been released.

[Severity: Low]
Is this accurate for all the stable kernels covered by the Fixes: tag?

A ULP is only refused on a listener when it has no .clone callback, see
inet_ulp_can_listen() in net/ipv4/inet_connection_sock.c:

	if (icsk->icsk_ulp_ops && !icsk->icsk_ulp_ops->clone)

v6.1, v6.12 and v6.18 still register smc_ulp_ops in net/smc/af_smc.c, with
.clone = smc_ulp_clone. It is then accepted on a listening TCP socket, and
tcp_cleanup_ulp() clears icsk_ulp_ops there too when the listener is
destroyed, so the same torn pointer can reach inet_clone_ulp().

The code change also covers this case. Could the message mention that older
kernels with the SMC ULP are affected as well?

> Note for the backports: before commit a3a128f611a9 ("inet: consolidate
> inet_csk_clone_lock()"), in v6.15, inet_clone_ulp() was called from a
> nested block: the new lines have to be added just before this call, with
> one more tab.

[Severity: Low]
This isn't a bug in the code, but should this note reference 55250b83b02a
("inet: reduce inet_csk_clone_lock() indent level") instead?

That commit, the direct parent of a3a128f611a9, is the one replacing the
nested 'if (newsk) {' block in inet_csk_clone_lock() with an early return, and
moving inet_clone_ulp() from two tabs to one. In a3a128f611a9,
inet_clone_ulp() is already at one tab in the context lines.

> diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
> index 7e1e8d3dc3a9e..7c15562c22a69 100644
> --- a/net/ipv4/inet_connection_sock.c
> +++ b/net/ipv4/inet_connection_sock.c
> @@ -1267,6 +1267,8 @@ struct sock *inet_csk_clone_lock(const struct sock *sk,
>  	newicsk->unhashed_state = 0;
>  	inet_sk_set_state(newsk, TCP_SYN_RECV);
>  
> +	/* a closing listener might have cleared its ops during the copy */
> +	newicsk->icsk_ulp_ops = READ_ONCE(inet_csk(sk)->icsk_ulp_ops);

[Severity: High]
This is a pre-existing issue, but can icsk_ca_ops be torn in the same way as
icsk_ulp_ops?

sock_copy() in net/core/sock.c copies both pointers from the unlocked
listener with the same memcpy, starting at an address that is only 4-byte
aligned:

	unsafe_memcpy(&nsk->sk_dontcopy_end, &osk->sk_dontcopy_end,

icsk_ca_ops is not read again from the listener after that, and the child
dereferences its copy in net/ipv4/tcp_minisocks.c.

In tcp_ecn_openreq_child(), when ecn_ok is set and AccECN is not used:

	if (inet_rsk(req)->ecn_ok && !tcp_ca_no_fallback_rfc3168(sk))

In tcp_ca_openreq_child(), when icsk_ca_setsockopt is set and the route does
not select an algorithm:

	     !bpf_try_module_get(icsk->icsk_ca_ops, icsk->icsk_ca_ops->owner)))

setsockopt(TCP_CONGESTION) is allowed on a live listener, and
tcp_reinit_congestion_control() in net/ipv4/tcp_cong.c then changes the
pointer:

	WRITE_ONCE(icsk->icsk_ca_ops, ca);

If this happens during the copy on a 64-bit kernel, and the upper 32 bits of
the old and new ops addresses differ, can the child end up dereferencing an
invalid pointer in softirq context?

On x86_64, built-in and module ops normally share their upper 32 bits, so the
realistic case would be switching between a static algorithm and a BPF
struct_ops one.

Would reading icsk_ca_ops again with READ_ONCE() after the copy, as done here
for the ULP, be enough to fix it?

[Severity: Medium]
What happens to the listener's subflow context when this re-read returns
NULL?

In this case inet_clone_ulp() returns early, but the child still has
is_mptcp == 1, and its icsk_ulp_data still points to the listener's context.

The commit message says the previous commit handles this, but the check in
subflow_syn_recv_sock() in net/mptcp/subflow.c only runs after
->syn_recv_sock() has returned:

	if (unlikely(ctx == listener)) {

For an IPv4 client connecting to a dual-stack AF_INET6 MPTCP listener that is
being closed, this seems to be reached earlier:

tcp_v4_syn_recv_sock()
  tcp_v6_mapped_child_init()
    inet_csk(newsk)->icsk_af_ops = &ipv6_mapped;
    mptcpv6_handle_mapped(newsk, true)
      subflow->icsk_af_ops = icsk->icsk_af_ops;

Does this last assignment write &ipv6_mapped to the shared context of the
listener?

If so, a native IPv6 child created at the same time on another CPU from the
same listener could take these ops in mptcp_subflow_tcp_fallback() in
net/mptcp/protocol.h:

	WRITE_ONCE(inet_csk(sk)->icsk_af_ops, ctx->icsk_af_ops);

This child is then dropped because the listener is no longer in TCP_LISTEN:

inet_csk_reqsk_queue_add()
  inet_child_forget()
    tcp_disconnect()

Its reset would then go through ipv6_mapped.queue_xmit, which is
ip_queue_xmit(), so the IPv6 peer would not get it.

This path already existed when the copied pointer was entirely NULL, but the
re-read also sends the "copied as valid, then cleared" case to it.

Could the child be detached from the listener's context before
opt_child_init() runs, or could mptcpv6_handle_mapped() skip a context whose
tcp_sock is not sk?

>  	inet_clone_ulp(req, newsk, priority);

[Severity: High]
Can this call a NULL function pointer if the listener's ULP is changed during
the clone?

inet_clone_ulp() only checks that the ops pointer is not NULL before doing:

	icsk->icsk_ulp_ops->clone(req, newsk, priority);

The commit message relies on "the other ULPs cannot be used with a listener",
but __tcp_set_ulp() in net/ipv4/tcp_ulp.c only enforces this while the socket
is in TCP_LISTEN:

	if (!ulp_ops->clone && sk->sk_state == TCP_LISTEN)

The clone path does not hold the lock that would keep the socket in this
state. With a plain TCP listener and CONFIG_XFRM_ESPINTCP, is the following
sequence possible?

CPU A                                CPU B
tcp_v4_rcv()
  sk->sk_state is TCP_LISTEN
                                     shutdown(SHUT_RDWR)
                                       inet_shutdown()
                                         tcp_disconnect()
                                           state is now TCP_CLOSE
                                     setsockopt(TCP_ULP, "espintcp")
                                       __tcp_set_ulp()
                                         icsk_ulp_ops = &espintcp_ulp
  tcp_check_req()
    inet_csk_clone_lock()
      READ_ONCE() gives &espintcp_ulp
      inet_clone_ulp()
        ->clone() is NULL

espintcp_ulp in net/xfrm/espintcp.c has no .clone, and its init callback does
not check the socket state. The tls ULP has no .clone either, but it needs an
extra connect() to reach TCP_ESTABLISHED first.

The window is narrow, and the missing ->clone check predates this patch, but
the later re-read can now replace a NULL copy with a newer value without
.clone.

Should ULPs without .clone be skipped here, with icsk_ulp_ops and
icsk_ulp_data cleared on the child in this case?

>  
>  	security_inet_csk_clone(newsk, req);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b%40kernel.org
