Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946525;
	b=5LBzU7DIcTMGNTZSrL/eBsDZcLiMG76gm7fw+NGdc5jXbKgbDUoTayDZC1aXbrTFDrpD
	 uYqEum4uiW22+8buONaqkD9/02O3yXDYnXL57yv22Wr9+BGFts76T3Uz+Gwd9CwPOzSFG
	 NIC6/fHEzz7ro21Py6BEhppob2OrlU2NywPNnmN6cAFIissMwGoqUa3pgcc61QmSuQ+DH
	 UNlJxx65nGqeNc9OJbGtkdD+oNNXPzzXqATe7AH6Pg9KvFJ3IO5gVgfw9TGhqFc9vaDzy
	 RT5GiqBQtgAoGOQOhs9ISncDgYpZLWCDXCLFn++h4W9kFeT4xA0yYJdKjiXduSf3kqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946525;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YHPQSavv8fwDFaoSJ/hHywYIHjnrw8/sIt2D0XXIojQ=;
	b=H4+YJCfcu0PLuP1OgqDq7le8Xgv1UQbMNXtPCmhWOpJ0Ok1/ppq1eQ9p0vd5sUW/bOYy
	 MaDtSW5X5GvCAcXyzXHmnJToC7XoBCrb1r0dSXsO2OsBY654zF/ZZeqYKCOSrjDRTj5nN
	 Q/Dp+QQtrK0l1RcTsmjjH3adKeZDMBwtgZGTpeOlnxMBk3mbFoAYGwX0y5EOdh8UfYM89
	 1l5WNLWB0W8pyjEREGRjuHP5QwizQKzQ3R/GiSDHBID8NzxL2X823/HOvh8vAgv+6QEvJ
	 hOn5qbikdVYvoHeZLUkAY8SuXnou7am4jnWo/AsB/Y9try9T9wuWceALDp8ge7PxDVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WF1QAnx9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8808D606A32F
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 23:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WF1QAnx9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA42A1F00936;
	Thu, 10 Dec 2026 23:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796946525;
	bh=YHPQSavv8fwDFaoSJ/hHywYIHjnrw8/sIt2D0XXIojQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WF1QAnx9Fu5Q171vjk07XJwE/0LJC/0qXYV25O3o2un+o824gRBn4LOjWJWNboQP/
	 eoSkd4kTfTZSDVell22lbs/g2HGGPNHPD4lwU5P2OOIsmC5uGs3Ysrriqetc9XVDu2
	 xbO/yGjmFtuR7emd51412zuh0e2B4d9JGDiCofBRr1SQjiKrM5tPpQjaKyf6Mwz0px
	 fWDp1t2x/5OmxoxwbHMptBssRh2T0WgxcGErcxMdy7ZyIbzY143/kSg3qFyVpCMggt
	 XyoL35GcXMuKLAuSuXLuoye5xzFkVR3c5o//SegDHtW/1k04h79l9V2rIlVcJtCUcZ
	 1x+RAaxqPk/WA==
Subject: Re: [PATCH mptcp-next v9 1/2] mptcp: bpf: fix NULL deref and UAF in
 bpf_mptcp_sock_from_subflow()
From: netdev-bot+sashiko@kernel.org
To: kalpan.jani@mpiricsoftware.com
Cc: mptcp@lists.linux.dev, shardul.b@mpiricsoftware.com, janak@mpiric.us,
 kalpanjani009@gmail.com, kuba@kernel.org
Date: Thu, 10 Dec 2026 23:48:44 +0000
Message-ID: <179694652444.3145.2287747411250080451@kernel.org>
In-Reply-To: <20261209100009.1798191-2-kalpan.jani@mpiricsoftware.com>
References: <20261209100009.1798191-2-kalpan.jani@mpiricsoftware.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] subflow_ulp_release() now restores the TCP callbacks and
  icsk_af_ops through mptcp_subflow_tcp_fallback() and then calls…
- [High] mptcp_subflow_free_ctx() sets MPTCP_DELEGATE_DEAD with
  set_mask_bits() first and only afterwards unpublishes the ctx…
- [Medium] bpf_mptcp_sock_from_subflow() still uses a plain load of
  tcp_sk(sk)->is_mptcp (sk_is_mptcp(), include/net/mptcp.h:140) to…
- [Medium] mptcp: redundant SOCK_RCU_FREE chains two RCU grace periods on
  close
- [Low] The patch annotates only one writer of tcp_sock::is_mptcp:
  WRITE_ONCE(tcp_sk(ssk)->is_mptcp, 0) in mptcp_subflow_free_ctx()…
- [Low] The patch makes two functional changes to subflow teardown that
  the commit message does not describe.

--

mptcp: bpf: fix NULL deref and UAF in bpf_mptcp_sock_from_subflow()

This patch makes bpf_mptcp_sock_from_subflow() load the subflow context
with rcu_dereference_check() and ->conn with smp_load_acquire(). It also
publishes ->conn with release stores. Dropping the subflow's parent
reference is deferred to an RCU callback, SOCK_RCU_FREE is set on every
msk, and bpf_skc_to_mptcp_sock() is no longer offered to sleepable
tracing programs.

Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/622

> diff --git a/net/mptcp/bpf.c b/net/mptcp/bpf.c
> index 74648ca1e99b5..fa05394a8480c 100644
> --- a/net/mptcp/bpf.c
> +++ b/net/mptcp/bpf.c
> @@ -193,8 +193,20 @@ static struct bpf_struct_ops bpf_mptcp_sched_ops = {
>  
>  struct mptcp_sock *bpf_mptcp_sock_from_subflow(struct sock *sk)
>  {
> -	if (sk && sk_fullsock(sk) && sk_is_tcp(sk) && sk_is_mptcp(sk))
> -		return mptcp_sk(mptcp_subflow_ctx(sk)->conn);
> +	struct mptcp_subflow_context *ctx;
> +	struct sock *conn;
> +
> +	if (sk && sk_fullsock(sk) && sk_is_tcp(sk) && sk_is_mptcp(sk)) {
> +		ctx = rcu_dereference_check(inet_csk(sk)->icsk_ulp_data,
> +					    lockdep_sock_is_held(sk) ||
> +					    rcu_read_lock_any_held());
> +		if (ctx) {

[Severity: Medium]
Is a NULL check enough to know that ctx really is a struct
mptcp_subflow_context?

sk_is_mptcp() is a plain read of tcp_sk(sk)->is_mptcp, and icsk_ulp_data
is loaded separately after it. Nothing checks that the ULP data belongs
to MPTCP. There is no icsk_ulp_ops check and no ctx->tcp_sock == sk check.

A passive child is hashed in tcp_v4_syn_recv_sock() before
subflow_syn_recv_sock() gets a chance to fall back:

subflow_syn_recv_sock()
  mptcp_subflow_drop_ctx()
    subflow_ulp_fallback()
      icsk->icsk_ulp_ops = NULL;
      rcu_assign_pointer(icsk->icsk_ulp_data, NULL);
      tcp_sk(sk)->is_mptcp = 0;

The peer can force this fallback by leaving MP_CAPABLE off the third
ACK. After accept() the socket is plain TCP. Userspace can then call
setsockopt(TCP_ULP, "tls"), which publishes a tls_context in
icsk_ulp_data.

Suppose a lockless reader, for example a tc program using
bpf_skc_lookup_tcp(), loaded is_mptcp == 1 before the fallback and was
stalled before the icsk_ulp_data load. Could it take the tls_context for
an MPTCP ctx and return whatever is at the ->conn offset as a struct
mptcp_sock?

The window is narrow. It needs a long stall between two adjacent loads,
such as on PREEMPT_RT or with vCPU preemption. The commit message says
it fixes the case where sk_is_mptcp(sk) does not imply a valid subflow
context, but only the NULL variant seems to be handled.

[ ... ]

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index 7cdd0a7e8296b..5d93ea6e88987 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h

[ ... ]

> @@ -822,14 +822,23 @@ mptcp_subflow_delegated_next(struct mptcp_delegated_action *delegated)
>  	return ret;
>  }
>  
> +void mptcp_subflow_free_ctx_rcu(struct rcu_head *head);
> +
>  static inline void mptcp_subflow_free_ctx(struct mptcp_subflow_context *subflow)
>  {
> +	struct sock *ssk = subflow->tcp_sock;
> +	struct inet_connection_sock *icsk = inet_csk(ssk);
>  	long old = set_mask_bits(&subflow->delegated_status, 0,
>  				 BIT(MPTCP_DELEGATE_DEAD));
>  
> -	/* a scheduled subflow is owned by mptcp_napi_poll(), which will free it */
> +	if (rcu_access_pointer(icsk->icsk_ulp_data) == subflow) {
> +		rcu_assign_pointer(icsk->icsk_ulp_data, NULL);
> +		WRITE_ONCE(tcp_sk(ssk)->is_mptcp, 0);

[Severity: Low]
This isn't a memory safety problem by itself, but is_mptcp is now only
partly annotated.

This writer uses WRITE_ONCE(). The other writers still use plain stores:
subflow_ulp_fallback() (tcp_sk(sk)->is_mptcp = 0), subflow_ulp_init()
(tp->is_mptcp = 1) and mptcp_stream_accept().

The lockless reader in bpf_mptcp_sock_from_subflow() goes through
sk_is_mptcp(), which is also a plain read:

include/net/mptcp.h:sk_is_mptcp() {
	return tcp_sk(sk)->is_mptcp;
}

Should the other writers and sk_is_mptcp() get matching
WRITE_ONCE()/READ_ONCE()? Otherwise KCSAN will keep reporting the race
this patch is reasoning about.

> +	}
> +
> +	/* A scheduled subflow is retired by mptcp_napi_poll(). */
>  	if (!(old & BIT(MPTCP_DELEGATE_SCHEDULED)))
> -		kfree_rcu(subflow, rcu);
> +		call_rcu(&subflow->rcu, mptcp_subflow_free_ctx_rcu);
>  }

[Severity: Medium]
Is SOCK_RCU_FREE on every msk still needed, given the other half of
this patch?

bpf_mptcp_sock_from_subflow() only reaches the msk through
icsk_ulp_data -> ctx -> ctx->conn. A non-NULL ctx->conn always owns a
reference on the msk. That reference comes from mptcp_sk_clone_init(),
from subflow_req->msk on the MP_JOIN path, or from the sock_hold() in
mptcp_subflow_create_socket().

With this patch the matching sock_put() only runs in
mptcp_subflow_free_ctx_rcu(), after the ctx grace period. A reader
that saw the ctx inside its RCU section therefore cannot see the msk
refcount reach zero. That deferral alone seems to cover the lifetime
problem described in the commit message.

With SOCK_RCU_FREE also set, a normal close now looks like this:

  __mptcp_close_ssk() / subflow_ulp_release()
    mptcp_subflow_free_ctx()
      call_rcu(&subflow->rcu, mptcp_subflow_free_ctx_rcu)
  <grace period 1>
  mptcp_subflow_free_ctx_rcu()
    sock_put(conn)        /* last msk reference */
      sk_free()
        sk_destruct()
          call_rcu(&sk->sk_rcu, __sk_destruct)  /* SOCK_RCU_FREE */
  <grace period 2>
  __sk_destruct()

So every established msk now waits for two grace periods in a row
before it is freed. Before this patch, mptcp_sk_clone_init() reset
SOCK_RCU_FREE on the passive msk, as inet_csk_clone_lock() does for
TCP children. The active msk never set it. Both were destroyed
synchronously once the last reference went away. Listening msks
already set the flag in mptcp_listen(), so they are unaffected.

The subflow side changes too. The batched kfree_rcu() becomes a
per-object call_rcu() on every subflow teardown, in both
mptcp_subflow_free_ctx() and mptcp_napi_poll(). That includes contexts
where ctx->conn is NULL, such as fallback or a failed MPC clone, where
there is no reference to drop.

Under heavy connection churn this keeps more socket memory pending in
RCU, adds callback load, and loses cache-hot slab reuse on every
normal unprivileged MPTCP close.

Is there a lockless reader that can reach the msk without going
through a ctx that still holds its reference? If there is, could the
commit message name it? If not, could the SOCK_RCU_FREE change be
dropped (keeping the reset in mptcp_sk_clone_init()), and kfree_rcu()
kept for contexts with no ->conn?

[Severity: High]
Can the ctx be freed while it is still published in icsk_ulp_data?

set_mask_bits() sets MPTCP_DELEGATE_DEAD before the ctx is unpublished.
If MPTCP_DELEGATE_SCHEDULED was already set, ownership passes to
mptcp_napi_poll() at that point. On another CPU it can do:

mptcp_napi_poll()
  bh_lock_sock_nested(ssk);
  sock_owned_by_user(ssk) -> true
  status = set_mask_bits(&subflow->delegated_status,
                         BIT(MPTCP_DELEGATE_SCHEDULED), 0);
  ...
  if (status & BIT(MPTCP_DELEGATE_DEAD))
      call_rcu(&subflow->rcu, mptcp_subflow_free_ctx_rcu);

Two callers reach mptcp_subflow_free_ctx() holding only lock_sock
ownership, so both are preemptible:

- __mptcp_close_ssk()
- subflow_ulp_release(), via tcp_done() during __release_sock() backlog
  processing

With PREEMPT_RCU, the freeing task can be preempted between
set_mask_bits() and rcu_assign_pointer(icsk->icsk_ulp_data, NULL). The
grace period can then end. mptcp_subflow_free_ctx_rcu() then drops the
parent reference and calls kfree() on the ctx, while icsk_ulp_data and
is_mptcp still point to it.

bpf_mptcp_sock_from_subflow(), for example called on skb->sk from a tc
or cgroup-skb program, would still find the ctx through icsk_ulp_data.
It would then call smp_load_acquire(&ctx->conn) on freed memory.

Would it work to unpublish icsk_ulp_data and clear is_mptcp before the
set_mask_bits() hand-off? That way removal happens before any
call_rcu().

[ ... ]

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

[Severity: Low]
This isn't a bug, but this hunk leaves a stray blank line before the
closing brace of the if (sk) block.

The commit message also leaves out two changes to teardown behaviour:

- subflow_ulp_release() now always calls mptcp_subflow_tcp_fallback(),
  outside the if (sk) block. This restores sk_data_ready,
  sk_state_change, sk_write_space, sk_error_report and icsk_af_ops on
  every ULP release. That includes the release == false case, where the
  ctx is kept for a later __mptcp_close_ssk().

- mptcp_subflow_free_ctx() now clears icsk_ulp_data and is_mptcp on
  every free path. That includes __mptcp_close_ssk() on a dead ssk the
  msk still references. After that, sk_is_mptcp() and
  mptcp_subflow_ctx() report a plain TCP socket.

The message only says that contexts are "retired through a shared RCU
callback". Could it explain why the callback and af_ops restore is
needed here?

>  
> +	mptcp_subflow_tcp_fallback(ssk, ctx);
>  	mptcp_subflow_ops_undo_override(ssk);
>  	if (release)
>  		mptcp_subflow_free_ctx(ctx);

[Severity: High]
Does this open a window where an MPTCP listener subflow still has the
mptcp ULP ops installed but has no ctx?

tcp_cleanup_ulp() clears icsk_ulp_ops only after ->release() returns:

net/ipv4/tcp_ulp.c:tcp_cleanup_ulp() {
	...
	icsk->icsk_ulp_ops->release(sk);
	module_put(icsk->icsk_ulp_ops->owner);
	...
}

With this change, subflow_ulp_release() on a listener subflow restores
icsk_af_ops. mptcp_subflow_free_ctx() then sets icsk_ulp_data to NULL
while icsk_ulp_ops is still set.

The third ACK for a pending request socket is processed without the
listener lock. tcp_v4_rcv() checks sk_state locklessly and then calls
tcp_check_req() -> inet_csk(sk)->icsk_af_ops->syn_recv_sock().

Meanwhile, closing the listening msk on another CPU can reach:

mptcp_check_listen_stop()
  mptcp_destroy()
    __mptcp_close_ssk()
      __tcp_close()
        inet_csk_destroy_sock()
          tcp_cleanup_ulp()
            subflow_ulp_release()     /* release == true */
              mptcp_subflow_free_ctx()

Suppose the softirq already loaded the MPTCP icsk_af_ops. In
subflow_syn_recv_sock(), listener = mptcp_subflow_ctx(sk) then reads
NULL, and it is dereferenced at create_child:

	child = listener->icsk_af_ops->syn_recv_sock(sk, skb, req, dst,
						     req_unhash, own_req, opt_child_init);

If the softirq instead ends up in tcp_v4_syn_recv_sock(),
inet_csk_clone_lock() copies icsk_ulp_ops (still set) and icsk_ulp_data
(now NULL). inet_clone_ulp() then calls subflow_ulp_clone() with
old_ctx == NULL. That NULL is dereferenced either in
subflow_ulp_fallback() -> mptcp_subflow_tcp_fallback() or through
old_ctx->icsk_af_ops.

Before this patch, subflow_ulp_release() never unpublished the listener
ctx and never restored icsk_af_ops. The ctx was only freed with
kfree_rcu(), so these softirq readers always saw valid memory.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209100009.1798191-1-kalpan.jani%40mpiricsoftware.com
