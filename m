Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089154;
	b=cIUHcIWg0qEw1HgWYYvj8KYGcR0XYad5K+PM6nuoSzJ//j6AQEXHutXK3p7hmaq+t8wJ
	 XH93HFpq5fwI+Nj0EFIfwsYXLWU+iM35wUjmUX+RGE7mjap5oQzQAlltsY4mR/i2t15GD
	 gGZ7H7tjxhvlVGLbQkONKbYZD7BJE+f4++gVhsSMWk+yfuEpRnZ8DKfj8RyVxV5I53lwr
	 Iy1v193bDXWeFtny8xHDWE9q+v4v5OPVGCrFVskujNXUEwdHlNSbMSdkNcaT5drG+YZzq
	 htP+sPEiZDlAni1MqNoP/4EnQjkQWp2+j1cNDS2fv6nIdR6TN4zjuuZFTWF3IyC0fBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089154;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3RqqfvnoVkxBQEUPmDfM4RAXYIak/0EARHBISWlf2LE=;
	b=YgBhTs5eB/mS38umd2/PBeM3KBsFyE0qa6UmbdI6ZbKL+lAlxZ6jo3kUmYfA1vSGHPbZ
	 EiJJXWYFYkAAemp9JvCQX2MpfCwIn9eD4Z0CKVLowlkyzx5Xw7dCyfqeKW87RWb4wCCfB
	 ao4+ThtZigZGi6sgiKkhJzPem69e9Qxk6DCVCWVAcck0nTXjThJztDLAN17QbRbW/+C7T
	 L9LXwY1Uqf+0xLTOF5ksodwWcHyn+Sb2JAbn+B3nAryT41Gj9BEP7hV0M3PZjjOgednbh
	 cum0EfnUC8/vhVaB9+cYSCSHnIJmvIHHFvyYTZj/wXyh7hv7A7bDr8+fC2ZvrOvrJqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3TNyF7p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606E4606A33F
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 05:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3TNyF7p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2021F000D9;
	Thu, 24 Dec 2026 05:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798089154;
	bh=3RqqfvnoVkxBQEUPmDfM4RAXYIak/0EARHBISWlf2LE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=d3TNyF7p7VEAIP3QHGHUR/OWJh+TO4NIKbItL50Czcc0102g2NaC8J6hai7gYoAay
	 PBA2RilFhGURAJ2lk9+5s3/ZNUmy9Y0a3q9G++uo6CHywbJVwg5RCPTpt8geLbkAep
	 vKUc/4wd5uQL419F5Qf29OlqMw2zgSfc0Vg+CdXVj+Nlyk3GWlXk0UbhXbM9FvGu3x
	 FkKPRcB5N+PxTrXBXXmamzUiDeP3eLyYfNf9ghJPkDTWGFR2IaVcBB/HIeEec0gJDK
	 aFLopyxAT/4EZP2p8Yx6TgM4EUVJffUKoPn+H95iSahHXz4dwE48K2I5XOj/VqYfhi
	 sr7Q1I1Ami+HQ==
Subject: Re: [PATCH mptcp-net 09/13] mptcp: detach refused MP_JOIN subflows
 from the socket
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, quanyeyang@proton.me, cuitao@kylinos.cn,
 kuba@kernel.org
Date: Thu, 24 Dec 2026 05:12:33 +0000
Message-ID: <179808915322.3131.15467958658077511751@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-9-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-9-1869f51c504b@kernel.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The new comment in __mptcp_flush_join_list(), 'grafted when
  queued: not orphaned by close()', states as unconditional something…
- [Low] mptcp: plain assignment to __rcu ssk->sk_wq in
  __mptcp_flush_join_list()

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the two
  places that detach an MPTCP subflow from the parent `struct socket`…
- [Medium] This problem wasn't introduced by this patch, but
  __mptcp_flush_join_list() fixes up sk_socket/sk_wq only for refused…

--

mptcp: detach refused MP_JOIN subflows from the socket

This commit detaches a passive MP_JOIN subflow from the parent socket when it
is refused while flushing the join list. Such a subflow is attached to the
socket when it is queued, and could otherwise keep pointing to a socket
released by close() until the worker closes the subflow.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index ea68d63644de3..92bd78e5575d5 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -1127,8 +1127,14 @@ static void __mptcp_flush_join_list(struct sock *sk, struct list_head *join_list
>  		bool slow = lock_sock_fast(ssk);
>  
>  		list_move_tail(&subflow->node, &msk->conn_list);
> -		if (!__mptcp_finish_join(msk, ssk))
> +		if (!__mptcp_finish_join(msk, ssk)) {
> +			/* grafted when queued: not orphaned by close() */

[Severity: Low]
This isn't a functional problem, but is the comment in
__mptcp_flush_join_list() accurate for every refused subflow?

mptcp_finish_join() adds the subflow to msk->join_list first, then calls
mptcp_sock_check_graft(), which only grafts when the parent has a socket:

net/mptcp/protocol.c:mptcp_sock_check_graft() {
	...
	sock = sk->sk_socket;
	...
	if (sock) {
		mptcp_sock_graft(ssk, sock);
	...
}

An msk that has not been accepted yet has a NULL sk_socket, but it can still
be owned by the user, for example by mptcp_worker(). An MP_JOIN subflow can
then be queued without being grafted, and still be refused at flush time if
the msk has left TCP_ESTABLISHED.

Clearing sk_socket and sk_wq again is harmless in that case. Could the
comment say that the subflow may have been grafted when queued?

> +			write_lock_bh(&ssk->sk_callback_lock);
> +			sk_set_socket(ssk, NULL);
> +			ssk->sk_wq = NULL;
> +			write_unlock_bh(&ssk->sk_callback_lock);

[Severity: Low]
This isn't a functional problem in practice, but should ssk->sk_wq be
cleared with RCU_INIT_POINTER() here instead of a plain assignment?

sk_wq is declared as an __rcu pointer in struct sock, and it is read
locklessly, without sk_callback_lock, for example by:

net/mptcp/subflow.c:__subflow_state_change() {
	...
	rcu_read_lock();
	wq = rcu_dereference(sk->sk_wq);
	if (skwq_has_sleeper(wq))
		wake_up_interruptible_all(&wq->wait);
	rcu_read_unlock();
	...
}

sk_stream_write_space() and the sock_def_*() callbacks use the same
pattern. Holding the ssk lock and sk_callback_lock on the write side
doesn't exclude a reader that only relies on rcu_read_lock(), so the
plain store lacks the WRITE_ONCE() that should pair with
rcu_dereference(), and KCSAN could report it as a data race.

The impact is negligible, since this is an aligned, pointer-sized store
of NULL, but sock_orphan() does the same detach with the RCU helper:

include/net/sock.h:sock_orphan() {
	...
	sk_set_socket(sk, NULL);
	RCU_INIT_POINTER(sk->sk_wq, NULL);
	...
}

and mptcp_sock_graft() sets the pointer with rcu_assign_pointer().

Could this new code use RCU_INIT_POINTER(ssk->sk_wq, NULL) as well? The
detach loop in __mptcp_close() has the same plain assignment, so would
it make sense to convert both sites together?

[Severity: Medium]
This isn't a bug introduced by this patch, but should the detach loop in
__mptcp_close() be doing the same thing as this new code?

Here, sk_set_socket(ssk, NULL) also resets ssk->sk_ino to 0:

include/net/sock.h:sk_set_socket() {
	...
	} else {
		/* Note: sk_uid is unchanged. */
		WRITE_ONCE(sk->sk_ino, 0);
	}
}

The loop in __mptcp_close() still uses raw assignments, so sk_ino is left
unchanged:

net/mptcp/protocol.c:__mptcp_close() {
	...
		ssk->sk_socket = NULL;
		ssk->sk_wq = NULL;
		unlock_sock_fast(ssk, slow);
	...
}

If a subflow outlives close(), for example while the DATA_FIN handshake
completes, does it keep reporting the inode of the released socket through
sock_i_ino() in inet_diag (idiag_inode) and /proc/net/tcp? A plain TCP orphan
reports 0 there.

Would a shared detach helper used at both sites make sense?

>  			mptcp_subflow_reset(ssk);
> +		}

[Severity: Medium]
This is a pre-existing issue, but what happens in __mptcp_flush_join_list()
to an accepted subflow that could not be grafted when it was queued?

Only the refused branch adjusts sk_socket and sk_wq here. Can the following
sequence leave a live subflow without a socket when
mem_cgroup_sockets_enabled is false?

CPU1
mptcp_stream_accept()
   lock_sock(newsk);
   __inet_accept(sock, newsock, newsk);
      /* sock_graft() not reached yet, newsk->sk_socket is NULL */

CPU2
mptcp_finish_join()
   /* sock_owned_by_user(parent) is true */
   list_add_tail(&subflow->node, &msk->join_list);
   mptcp_sock_check_graft(parent, ssk);
      /* sk_socket is NULL, nothing is grafted */

CPU1
   sock_graft()
   mptcp_graft_subflows()
      /* join_list not flushed, only conn_list is walked */
   release_sock()
      mptcp_release_cb()
         __mptcp_flush_join_list()
            /* accepted, moved to conn_list, not grafted */

mptcp_graft_subflows() only flushes the join list before its graft loop in
this case:

net/mptcp/protocol.c:mptcp_graft_subflows() {
	...
	if (mem_cgroup_sockets_enabled) {
		LIST_HEAD(join_list);
		...
		__mptcp_flush_join_list(sk, &join_list);
	}
	...
}

The subflow would then keep NULL sk_socket and sk_wq until it is closed.
__tcp_check_space() would always return early for it:

net/ipv4/tcp_input.c:__tcp_check_space() {
	...
	if (!sock || !test_bit(SOCK_NOSPACE, &sock->flags))
		return;
	...
}

and tcp_rcvbuf_grow() would be skipped on its out-of-order receive path:

	/* do not grow rcvbuf for not-yet-accepted or orphaned sockets. */
	if (sk->sk_socket)
		tcp_rcvbuf_grow(sk, tp->rcvq_space.space);

Before commit e777a7fb06b1 ("mptcp: grafting MPJ subflow earlier"),
__mptcp_finish_join() grafted the subflow at flush time, which covered this
window. Should accepted subflows that are still missing a socket be grafted
here, or should mptcp_graft_subflows() flush the join list unconditionally?

>  		if ((1 << ssk->sk_state) & (TCPF_CLOSE | TCPF_CLOSE_WAIT))
>  			closed = true;
>  		unlock_sock_fast(ssk, slow);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b%40kernel.org
