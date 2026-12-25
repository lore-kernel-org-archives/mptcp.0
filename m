Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198693;
	b=1UJokL222t8Lg8tNoRJLWZSeqBqh9Pj28MLDdL02l4EtQxIjCYAAjyNVrzMHVyyKT6Wm
	 Up7C/SDYUl9bvqql0q4Lve9ZIyjmZ/zHqtJAgd505w03jCMqEgC49B7SYJqIndX1tqlwF
	 4kbNSNWhmqLuqa0OO1b6RFS99f1JzyvAamn96BPQlar7WcYPAmrqrfEbTajfPeG3Rdthg
	 5rSOPOrb3wfANEm6zGUDmphdidFqZ0O7we3W7Xt6S8yT0YihC0iwLqqsvPNTYbBFhYFfq
	 0X2FdyAZiXKF7ZQ2RVkQS1BYzR42OrzY/xOzQQgoVWkitsQa2Bs3Bo3u9MnPPQWztww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198693;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Z+HM+vA1VvA3XDVlIwLQavl/oVQ9V2SV/9IUilWFJfI=;
	b=i7D3Hy+Cu6Zu4Z49DydJ9XFAnJcr7lQNhFzGIMhDOMtkEy0E2jQ8MZjug/MCovLEedlK
	 0GzX8cyhD3VBzGQy3xgWjI4GFiSU6KCfujbKGTHFnkIpobZIyZ8RsSmLRbCIu/aggnmL/
	 s4m8loncrCPHjj2QQSTZicoiIF8Xs4LJTbYM0A59nB5XPqfafAhu+i1SHDggYYGzpzK6M
	 rt8W9/FfT4l6muqy1pVgTnSmuYKB5G4Kxxm0RFQGx23Z11oouqQkH7+ExUEpK9IFyaONY
	 jDIpRu5hiVR7tqOnI9mDQvG47MKw5+26gPaJFJukqimUMLSRdz1ZdooRxfiDm8ZLRfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDz3EHpT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74033606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 11:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDz3EHpT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF7E31F000DA;
	Fri, 25 Dec 2026 11:38:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798198693;
	bh=Z+HM+vA1VvA3XDVlIwLQavl/oVQ9V2SV/9IUilWFJfI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JDz3EHpT1tupKARLwVrB0NcOsdm3DfprUzMa1SAY7ZsR3qTNxfq9ky42/9QBlqDK3
	 CdG2El+eU37SlarNaUodLogMMMdBJ9nkymkLmXrrUT/je5pu1c0jOyecYyyBmBzew3
	 vHrDEk3rpwugezfGrG0uR84cQhzQJOZGXLIFJbkGrDqmATQzoG7VC/oVjY8IbObbEf
	 MpE0RgGhVfAS+PFw284emS8+/6Y/URtrQvnnbKQtk4slOTSChSAiBeBWLE6xN+abLd
	 KAMZrox4DinJ916AToNRARI6jL6SORs0D6AbTCJq7HG1I7lVU1ebVtfxNVHxejTk9E
	 9QjpHtxGaoAEQ==
Subject:
 Re: [PATCH mptcp-net v2 02/16] tcp: ulp: fix torn ops when cloning a listener
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 25 Dec 2026 11:38:12 +0000
Message-ID: <179819869241.3131.14847420144709395952@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-2-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-2-92406df01764@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 (1) · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The crash in inet_clone_ulp() stays reachable after this fix,
  through a NULL ->clone call.
- [Medium] The commit message overstates what the fix covers.
- [Low] The patch adds a lockless READ_ONCE() of the listener's
  icsk_ulp_ops in inet_csk_clone_lock(), but converts only one of the…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but the same
  shutdown() plus setsockopt(TCP_ULP, "espintcp") race can cause a use-…

--

tcp: ulp: fix torn ops when cloning a listener

A listener is cloned without its lock, so a concurrent close can clear
icsk_ulp_ops during the copy and leave the child with a torn pointer. This
commit reads the pointer again from the listener with READ_ONCE() when the
copied value is not NULL, and clears it with WRITE_ONCE() in
tcp_cleanup_ulp().

> To fix this, read this pointer from the listener again, in one go. If it
> was not set, don't do that: after a shutdown, the listener can get a ULP
> that cannot be cloned, e.g. espintcp.
>
> Only the MPTCP listeners are affected, even with plain TCP clients: the
> other ULPs cannot be used with a listener.

[Severity: Medium]
Is it accurate that only the MPTCP listeners are affected?

A plain TCP listener seems able to crash at the same call site in
inet_clone_ulp() in net/ipv4/inet_connection_sock.c:

	icsk->icsk_ulp_ops->clone(req, newsk, priority);

This would happen if the listener is shut down and given espintcp while a
softirq is already cloning it. __tcp_set_ulp() in net/ipv4/tcp_ulp.c refuses
a ULP without a clone callback only in the listen state:

	if (!ulp_ops->clone && sk->sk_state == TCP_LISTEN)
		goto out_err;

The new check on newicsk->icsk_ulp_ops only helps when the copied pointer was
entirely NULL. If the pointer was set just before the copy, or was torn by
being set during the copy, the second read returns &espintcp_ulp, which has no
clone callback.

The note below the '---' line mentions the case where the ULP is set just
before the copy, but not the torn one, and it is not part of the commit
message in git, so it won't be visible to people doing the backports.

Could the sentence about MPTCP listeners be qualified, and the remaining
limitation be moved to the commit message, or the gap be closed?

> diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
> index 7e1e8d3dc3a9e..d4185f561d3bc 100644
> --- a/net/ipv4/inet_connection_sock.c
> +++ b/net/ipv4/inet_connection_sock.c
> @@ -1267,6 +1267,9 @@ struct sock *inet_csk_clone_lock(const struct sock *sk,
>  	newicsk->unhashed_state = 0;
>  	inet_sk_set_state(newsk, TCP_SYN_RECV);
>  
> +	/* a closing listener might have cleared its ops during the copy */
> +	if (newicsk->icsk_ulp_ops)
> +		newicsk->icsk_ulp_ops = READ_ONCE(inet_csk(sk)->icsk_ulp_ops);
>  	inet_clone_ulp(req, newsk, priority);

[Severity: High]
Can inet_clone_ulp() still call a NULL clone callback here, when the pointer
is being set by __tcp_set_ulp() instead of being cleared by
tcp_cleanup_ulp()?

With CONFIG_INET_ESPINTCP=y, an unprivileged local user controlling both the
client and a plain TCP listener could trigger this sequence:

CPU1 (softirq)
tcp_v4_rcv()
   sk->sk_state is TCP_LISTEN, checked without the socket lock

CPU2 (userspace)
shutdown(SHUT_RD)
   inet_shutdown()
      disconnect(), the listener moves to TCP_CLOSE
setsockopt(TCP_ULP, "espintcp")
   __tcp_set_ulp()
      accepted, the socket is no longer in TCP_LISTEN
      icsk->icsk_ulp_ops = ulp_ops;

CPU1
inet_csk_clone_lock()
   sock_copy() runs just after, or during, this store
   newicsk->icsk_ulp_ops is not NULL, complete or torn
   READ_ONCE() returns &espintcp_ulp
   inet_clone_ulp()
      icsk->icsk_ulp_ops->clone(), which is NULL

espintcp_ulp in net/xfrm/espintcp.c only sets .name, .owner and .init, and
espintcp_init_sk() doesn't check the socket state.

For the torn case, doesn't the second read only turn a bad dereference into a
NULL function pointer call in softirq context?

Checking the clone callback alone doesn't look sufficient: the child would
also have inherited sk_prot, the socket callbacks, sk_destruct and
icsk_ulp_data from espintcp.

Could the ULP attach be prevented while clones can still be in flight, or the
child be discarded or cleaned up safely in this case?

[Severity: Critical]
This isn't a bug introduced by this patch, but can the same shutdown() plus
setsockopt(TCP_ULP, "espintcp") race also lead to a use-after-free and a
double free of the espintcp ctx, without going through the clone callback?

espintcp_init_sk() in net/xfrm/espintcp.c modifies the socket first:

	rcu_assign_pointer(icsk->icsk_ulp_data, ctx);
	...
	sk->sk_destruct = espintcp_destruct;

and __tcp_set_ulp() in net/ipv4/tcp_ulp.c only stores the ops afterwards:

	err = ulp_ops->init(sk);
	if (err)
		goto out_err;

	icsk->icsk_ulp_ops = ulp_ops;

If a softirq that already passed the TCP_LISTEN check runs sock_copy() between
the two, the child gets espintcp_destruct and the ctx pointer, but with
icsk_ulp_ops set to NULL.

The new check then skips the second read, inet_clone_ulp() returns early, and
nothing appears to reset sk_destruct or icsk_ulp_data in the child.

The parent is no longer in TCP_LISTEN, so the child is destroyed right away:

inet_csk_reqsk_queue_add()
   inet_child_forget()
      inet_csk_destroy_sock()
         ...
         __sk_destruct()
            espintcp_destruct()
               kfree(ctx)

The original socket still uses ctx in its callbacks, release_cb, work item and
close(), then frees it again in its own destructor.

A NULL check on the clone callback wouldn't cover this. Could the attach be
prevented while lockless clones can still be running, or the inherited ULP
state be detected and reset in the child?

>  
>  	security_inet_csk_clone(newsk, req);
> diff --git a/net/ipv4/tcp_ulp.c b/net/ipv4/tcp_ulp.c
> index b58045df101e5..8bc0ec5b8a83b 100644
> --- a/net/ipv4/tcp_ulp.c
> +++ b/net/ipv4/tcp_ulp.c
> @@ -124,7 +124,8 @@ void tcp_cleanup_ulp(struct sock *sk)
>  		icsk->icsk_ulp_ops->release(sk);
>  	module_put(icsk->icsk_ulp_ops->owner);
>  
> -	icsk->icsk_ulp_ops = NULL;
> +	/* Paired with READ_ONCE() in inet_csk_clone_lock() */
> +	WRITE_ONCE(icsk->icsk_ulp_ops, NULL);

[Severity: Low]
Should the other writer be converted too?

The new READ_ONCE() in inet_csk_clone_lock() can also race with
__tcp_set_ulp() in net/ipv4/tcp_ulp.c, which still uses a plain store:

	icsk->icsk_ulp_ops = ulp_ops;

The commit message mentions that a listener can get espintcp after a shutdown,
so this store can run while a softirq that already passed the lockless
TCP_LISTEN check is cloning the socket.

No runtime effect is expected from this, but the pairing described in the
comment looks incomplete. Could __tcp_set_ulp() use WRITE_ONCE() as well?

>  }
>  
>  static int __tcp_set_ulp(struct sock *sk, const struct tcp_ulp_ops *ulp_ops)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764%40kernel.org
