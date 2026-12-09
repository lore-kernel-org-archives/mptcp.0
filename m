Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812105;
	b=DpzXDUNztKLgu6UOBUOe0Ir4qGvUASkXeB3pH1RRY8EQA1i7xjGB0rV12PzHrLAYts3s
	 gjbdGJQ8HlnnImDEkBPvHVh346q70aj443mUev245hBCANei2+QC0PzDJU0B/23FAtGM9
	 4AyjLB+ejjWQ7pT0aQ2oeApWEXwbo1Umly6Q1WaTZICFx3xHYj0GfScsj6KvroXUxYS+R
	 ayFtNaQFaptXlgNuJp3KosrX+ErXMTc24J91O3VGEah/zv63MQ2a4IOU4qWR7L5nIg4of
	 yo6a5hQcESp9kfJK2xU7/L+CgBAOx45F87D2WeRj2ZYDtTzCYi4h605vNZqaNtK65/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812105;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CkveHIe3rX4THZiKiabBLxx+z2vJOYHXFxk95WucIsM=;
	b=TV6WGu5kFY9Il1srweY/2PlY2ch761aboyEDHhb/ETIkNIVrBD5Z7Nd70TD7Z7ZE0peY
	 yHeXwUEPHSTVNmNDgzTc1Vsfqslbz+VH/V3GfJY2TYnkKc7UIWzjSvp2rOiZxjGUSLlTw
	 f+uaSRJ4YPj4IvsLJIjPU8IGsBj0tucXfibExuoi7YwpEzXsbXLpdynF58k0a6I2I6zLu
	 Irjk7JXx68Gc9sy+kX1pyh6uDvbAq321LXPOUaY/Z+PrlMe0m/t86XX/tKpHB7vvu+L1E
	 yLD5YoghaWm/76VPZxS6+uzQ8T9EzxkdyHR72OkWUFctxsBfe+pgH0/jhV/PizExVjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuERvsrb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD3E606A32D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 10:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuERvsrb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AC391F0092B;
	Wed,  9 Dec 2026 10:28:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812105;
	bh=CkveHIe3rX4THZiKiabBLxx+z2vJOYHXFxk95WucIsM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FuERvsrbWWdKH5o+eniLbAi4FvLzVVP29wUwBo1rq1JJhsYXaWeUODLQ3FNb9Agoe
	 4R1D1JrWTHrTHcAJKLT6GQlJ2i/26Ra9lqHO9dWrff+eYI1ikMNbQYYj+Xp/dw81Ed
	 6XIOCuByA6ooZzZe4yYh0NJqCmyyWf5kISq6m3tJfLw4Fh21OipfuaentWya79Stq8
	 dr9fquZ4gdlTt2aNHWif/u3GVOWoFxaItHo27x9eTaUQEFbvzMfkq1p/9q8CqpAy4H
	 2QtNj0m2yypieOsQsHW3yH1VyJ9Bc1nUllffvN5QY4oQK58JR7ay7XFliKPHASBcE7
	 9Nnt0bwXTX6fA==
Message-ID: <sashiko-outbox-258510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v9 1/2] mptcp: bpf: fix NULL deref and UAF in
 bpf_mptcp_sock_from_subflow()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kalpan Jani" <kalpan.jani@mpiricsoftware.com>, mptcp@lists.linux.dev
In-Reply-To: <20261209100009.1798191-2-kalpan.jani@mpiricsoftware.com>
References: <20261209100009.1798191-1-kalpan.jani@mpiricsoftware.com>
 <20261209100009.1798191-2-kalpan.jani@mpiricsoftware.com>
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
Date: Wed, 09 Dec 2026 10:28:24 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] mptcp: clearing icsk_ulp_data in mptcp_subflow_free_ctx()
  breaks listeners
- [Medium] mptcp: mptcp_subflow_free_ctx() retires ctx before clearing
  icsk_ulp_data
- [Medium] mptcp: redundant SOCK_RCU_FREE chains two RCU grace periods
  on close
- [Low] mptcp: unmarked concurrent accesses to tcp_sk(sk)->is_mptcp in
  sk_is_mptcp()
--

commit 9ef36b23042281b3c40f54cba0608a84069dcd92
Author: Kalpan Jani <kalpan.jani@mpiricsoftware.com>

mptcp: bpf: fix NULL deref and UAF in bpf_mptcp_sock_from_subflow()

This commit hardens lockless subflow-to-mptcp_sock lookups in
bpf_mptcp_sock_from_subflow() using RCU and acquire/release ordering,
defers releasing the subflow's parent socket reference until after an RCU
grace period, sets SOCK_RCU_FREE on all MPTCP sockets, and disallows
bpf_skc_to_mptcp_sock() in sleepable tracing programs.

> diff --git a/net/mptcp/bpf.c b/net/mptcp/bpf.c
> index 74648ca1e99b5..fa05394a8480c 100644
> --- a/net/mptcp/bpf.c
> +++ b/net/mptcp/bpf.c
> @@ -193,8 +193,20 @@ static struct bpf_struct_ops bpf_mptcp_sched_ops =3D=
 {
> =20
>  struct mptcp_sock *bpf_mptcp_sock_from_subflow(struct sock *sk)
>  {
> -	if (sk && sk_fullsock(sk) && sk_is_tcp(sk) && sk_is_mptcp(sk))
> -		return mptcp_sk(mptcp_subflow_ctx(sk)->conn);
> +	struct mptcp_subflow_context *ctx;
> +	struct sock *conn;
> +
> +	if (sk && sk_fullsock(sk) && sk_is_tcp(sk) && sk_is_mptcp(sk)) {
> +		ctx =3D rcu_dereference_check(inet_csk(sk)->icsk_ulp_data,
> +					    lockdep_sock_is_held(sk) ||
> +					    rcu_read_lock_any_held());
> +		if (ctx) {
> +			/* Pair with the release stores publishing ctx->conn. */
> +			conn =3D smp_load_acquire(&ctx->conn);
> +			if (conn)
> +				return mptcp_sk(conn);
> +		}
> +	}
> =20
>  	return NULL;
>  }

[Severity: Low]
Should sk_is_mptcp() use READ_ONCE() and the remaining writers use
WRITE_ONCE() on tcp_sk(sk)->is_mptcp?

This patch adds WRITE_ONCE(tcp_sk(ssk)->is_mptcp, 0) in
mptcp_subflow_free_ctx() for lockless BPF readers, but sk_is_mptcp() in
include/net/mptcp.h still performs an unmarked read, and
subflow_ulp_fallback(), subflow_ulp_init(), and mptcp_stream_accept() still
perform unmarked writes.  Calling bpf_skc_to_mptcp_sock() concurrently with
subflow teardown or fallback will trigger KCSAN data-race warnings.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 14fca55d46199..0f9e8de194359 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -3474,6 +3474,11 @@ static void __mptcp_init_sock(struct sock *sk)
>  	mptcp_pm_data_init(msk);
>  	spin_lock_init(&msk->fallback_lock);
> =20
> +	/* the returned parent msk may be handed to lockless readers
> +	 * (bpf_skc_to_mptcp_sock()); free it after an RCU grace period
> +	 */
> +	sock_set_flag(sk, SOCK_RCU_FREE);
> +
>  	/* re-use the csk retrans timer for MPTCP-level retrans */
>  	timer_setup(&sk->mptcp_retransmit_timer, mptcp_retransmit_timer, 0);
>  	timer_setup(&msk->sk.mptcp_tout_timer, mptcp_tout_timer, 0);
> @@ -4056,7 +4061,6 @@ struct sock *mptcp_sk_clone_init(const struct sock =
*sk,
>  	/* passive msk is created after the first/MPC subflow */
>  	msk->subflow_id =3D 2;
> =20
> -	sock_reset_flag(nsk, SOCK_RCU_FREE);
>  	security_inet_csk_clone(nsk, req);
> =20
>  	/* this can't race with mptcp_close(), as the msk is

[Severity: Medium]
Is setting SOCK_RCU_FREE on all MPTCP sockets redundant now that
sock_put(conn) is deferred to mptcp_subflow_free_ctx_rcu()?

Every non-NULL ctx->conn holds a reference on the parent mptcp_sock until
mptcp_subflow_free_ctx_rcu() runs after an RCU grace period, which already
covers all lockless bpf_skc_to_mptcp_sock() readers (and listening MPTCP
sockets already set SOCK_RCU_FREE separately).

Keeping SOCK_RCU_FREE set on established sockets causes sk_destruct() to
queue a second sequential call_rcu() grace period after the last subflow
context drops its reference.  This doubles RCU-deferred socket retention
and prevents cache-hot SLUB reuse under high connection churn.

Also, mptcp_subflow_free_ctx() and mptcp_napi_poll() now use per-object
call_rcu() even when ctx->conn is NULL, where batched kfree_rcu() could
still be used.

[ ... ]

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index 7cdd0a7e8296b..5d93ea6e88987 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h

[ ... ]

> @@ -822,14 +822,23 @@ mptcp_subflow_delegated_next(struct mptcp_delegated=
_action *delegated)
>  	return ret;
>  }
> =20
> +void mptcp_subflow_free_ctx_rcu(struct rcu_head *head);
> +
>  static inline void mptcp_subflow_free_ctx(struct mptcp_subflow_context *=
subflow)
>  {
> +	struct sock *ssk =3D subflow->tcp_sock;
> +	struct inet_connection_sock *icsk =3D inet_csk(ssk);
>  	long old =3D set_mask_bits(&subflow->delegated_status, 0,
>  				 BIT(MPTCP_DELEGATE_DEAD));
> =20
> -	/* a scheduled subflow is owned by mptcp_napi_poll(), which will free i=
t */
> +	if (rcu_access_pointer(icsk->icsk_ulp_data) =3D=3D subflow) {
> +		rcu_assign_pointer(icsk->icsk_ulp_data, NULL);
> +		WRITE_ONCE(tcp_sk(ssk)->is_mptcp, 0);
> +	}
> +
> +	/* A scheduled subflow is retired by mptcp_napi_poll(). */
>  	if (!(old & BIT(MPTCP_DELEGATE_SCHEDULED)))
> -		kfree_rcu(subflow, rcu);
> +		call_rcu(&subflow->rcu, mptcp_subflow_free_ctx_rcu);
>  }

[Severity: Medium]
Can setting MPTCP_DELEGATE_DEAD before clearing icsk->icsk_ulp_data cause a
use-after-free in lockless RCU readers?

When __mptcp_close_ssk() calls mptcp_subflow_free_ctx() in preemptible
process context while MPTCP_DELEGATE_SCHEDULED is set, mptcp_napi_poll() on
another CPU can observe MPTCP_DELEGATE_DEAD and queue call_rcu() before
icsk->icsk_ulp_data is unpublished:

CPU0                  CPU1                      CPU2
__mptcp_close_ssk()
  lock_sock_nested()
  mptcp_subflow_free_ctx()
    set DEAD bit
    (preempted)
                      mptcp_napi_poll()
                        bh_lock_sock_nested()
                        sees DEAD, clears SCHED
                        bh_unlock_sock()
                        call_rcu(..., free_ctx)
                      ... RCU grace period ...
                      mptcp_subflow_free_ctx_rcu()
                        sock_put(conn)
                        kfree(subflow)
                                                bpf_mptcp_sock_from_subflow=
()
                                                  ctx =3D icsk_ulp_data
                                                  ctx->conn
                                                    <-- use-after-free

Unpublishing icsk->icsk_ulp_data and tcp_sk(ssk)->is_mptcp before setting
BIT(MPTCP_DELEGATE_DEAD) would prevent mptcp_napi_poll() from retiring the
context while it is still reachable.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 85695fe00cc38..2402fc87fd091 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c

[ ... ]

> @@ -2145,9 +2160,10 @@ static void subflow_ulp_release(struct sock *ssk)
>  		if (!release && !test_and_set_bit(MPTCP_WORK_CLOSE_SUBFLOW,
>  						  &mptcp_sk(sk)->flags))
>  			mptcp_schedule_work(sk);
> -		sock_put(sk);
> +
>  	}
> =20
> +	mptcp_subflow_tcp_fallback(ssk, ctx);
>  	mptcp_subflow_ops_undo_override(ssk);
>  	if (release)
>  		mptcp_subflow_free_ctx(ctx);

[Severity: High]
Can synchronously clearing icsk->icsk_ulp_data in mptcp_subflow_free_ctx()
cause a NULL pointer dereference when closing a listening MPTCP socket?

Incoming TCP SYN and 3WHS ACK processing accesses the listener subflow
under rcu_read_lock() without holding the listener socket lock.  Closing
the listener runs subflow_ulp_release() synchronously inside
inet_csk_destroy_sock(), clearing icsk->icsk_ulp_data before an RCU grace
period elapses and before tcp_cleanup_ulp() clears icsk_ulp_ops:

CPU0                                 CPU1
tcp_v4_rcv() (rcu_read_lock)
  tcp_check_req(listener_ssk, ...)
    subflow_syn_recv_sock()
                                     mptcp_close()
                                       ...
                                       __tcp_close(listener_ssk, 0)
                                         inet_csk_destroy_sock()
                                           tcp_cleanup_ulp()
                                             subflow_ulp_release()
                                               mptcp_subflow_free_ctx()
                                                 icsk_ulp_data =3D NULL
      listener =3D mptcp_subflow_ctx()
      listener->icsk_af_ops
        <-- NULL pointer dereference

This triggers a kernel NULL pointer dereference in softirq context on
listener close (and similarly affects subflow_data_ready(),
subflow_ulp_clone(), subflow_check_req(), and
mptcp_subflow_init_cookie_req(), which all dereference mptcp_subflow_ctx()
without a NULL check).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209100009.1798=
191-1-kalpan.jani@mpiricsoftware.com?part=3D1
