Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347917;
	b=purRcwPqFS1yS3HaW+hj0gBMdstzhv6vwBj9+JZyd6rVFlJZaOWq71H8uUc2hoJEbtvO
	 xC2E5uBXnjk3N0WgIZ3m725W4visVM5K2IFGdXx2a7nY2oqUKHNgecn21Omj9JtnVEzxU
	 Dzk2g5T0ARH4xVuoTU5mQka0UKeuQOImWg4uijtKX4W5PU2mgkpyzC4HseJ5tiKwtRRXM
	 OXK4vAfsZDX2Usn1SStReFcV5tQbqrc4YRDtm1Bc1gj/4VGj0NFdFe91Oxz3lae87OE3q
	 TX+XZ6R3waFG38Q3SKo9DgRy10bFDD7cRjEafM843p31ZEkFkmethpbjqAlAOWylNFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347917;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+Nn/tJ4hHNOjJbecnU7OxBT4ipUusWXy5F0tdzYKwB0=;
	b=h6wHDdF5mulxIw6DTwmJQBTAseQIwG6746NsSCp1aiNiNqUI85PWCP9qZS9WGbYyXuUs
	 3eQ/pBBTGRQhnFmf/vTdVObqeV6ZvWG65KjWpQVYb5t0xYPPDZuRDOvazp3T4WH0pufmK
	 /akPVBTW8zfsHKx0k+D4iJpraLvsY+4BRvBLW9wXJnJjxF2R7SGfj0+3FnNzAZqDlJ/NU
	 IDHhF7exDu5+p4KTWsyopm3+3Mmn2XnlxdcHgVGjXTXjyEBZWq+YMlNbJ649vag4GzRU0
	 Bj+W2NrMhBgVlUxNhdmPN9918HWXSuPLPH+KJ/VnKuy0RwuV9T+Ay6BW7HMZvgo16oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2X3D+E6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35171606A322
	for <mptcp@lists.linux.dev>; Fri,  4 Dec 2026 01:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2X3D+E6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B20861F000C2;
	Fri,  4 Dec 2026 01:31:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796347917;
	bh=+Nn/tJ4hHNOjJbecnU7OxBT4ipUusWXy5F0tdzYKwB0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=h2X3D+E6OfPFQ3oVpQy7LuFpdvqMwjKtAGYYViY7N0MCijZ4gp3QchgmUe6CM9TYI
	 dnbqN+bmP529D6rd+jA07r2neajI8JJuNIPPvOZoU9vXi7Aba3V/4wqBCCQTKZkhbL
	 A1WapK1BInftYrrMRGK4d3jPkyF3nyEP9+rKNks6poP2cj/CuJBcxI2PLMUJ/jTXRh
	 pA1MuxjCkQIEpfpCPoMiHrIJ2LD6n2r0EHDTjBNIx63sUWVil/yYMsCNKjd66XsfvP
	 NXhuXb36LsQp7X//+luJ74kS5oQLE5Qqhqv4YL+vVtSdNKIOlSt7o4Qtqabugss6sz
	 YQ+XT0+lpzW5Q==
Subject: Re: [PATCH mptcp-next v8] mptcp: bpf: fix NULL deref and UAF in
 bpf_mptcp_sock_from_subflow()
From: netdev-bot+sashiko@kernel.org
To: kalpan.jani@mpiricsoftware.com
Cc: mptcp@lists.linux.dev, shardul.b@mpiricsoftware.com, janak@mpiric.us,
 kalpanjani009@gmail.com, kuba@kernel.org
Date: Fri, 04 Dec 2026 01:31:56 +0000
Message-ID: <179634791625.3143.5044036394253805128@kernel.org>
In-Reply-To: <20261202120552.1973095-1-kalpan.jani@mpiricsoftware.com>
References: <20261202120552.1973095-1-kalpan.jani@mpiricsoftware.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] mptcp_subflow_free_ctx() (net/mptcp/protocol.h) sets
  MPTCP_DELEGATE_DEAD first.
- [High] The patch makes mptcp_subflow_free_ctx() NULL icsk_ulp_data and
  clear is_mptcp on the ULP-release path.
- [Medium] The commit body says "Keep bpf_skc_to_mptcp_sock() unavailable
  to sleepable tracing programs".
- [Low] subflow_ulp_release() (net/mptcp/subflow.c) now always calls
  mptcp_subflow_tcp_fallback(ssk, ctx).
- [Low] The patch now sets SOCK_RCU_FREE on every msk in
  __mptcp_init_sock(), active and passive, and drops the…

--

mptcp: bpf: fix NULL deref and UAF in bpf_mptcp_sock_from_subflow()

This commit changes bpf_mptcp_sock_from_subflow() to load the subflow
context under RCU and the parent socket with acquire semantics. It
publishes ctx->conn with release stores, and it moves the subflow's
parent reference drop into an RCU callback that also frees the context.
It also sets SOCK_RCU_FREE on every msk and hides bpf_skc_to_mptcp_sock()
from sleepable programs.

Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/622

> diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
> index 1f35a18ef3996..eedc0371548c6 100644
> --- a/kernel/trace/bpf_trace.c
> +++ b/kernel/trace/bpf_trace.c
> @@ -1765,7 +1765,7 @@ tracing_prog_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
>  	case BPF_FUNC_skc_to_unix_sock:
>  		return &bpf_skc_to_unix_sock_proto;
>  	case BPF_FUNC_skc_to_mptcp_sock:
> -		return &bpf_skc_to_mptcp_sock_proto;
> +		return prog->sleepable ? NULL : &bpf_skc_to_mptcp_sock_proto;

[Severity: Medium]

The commit message says:

    Keep bpf_skc_to_mptcp_sock() unavailable to sleepable tracing programs,
    which cannot rely on the required RCU protection.

Is "keep" accurate here? Before this patch, tracing_prog_func_proto()
always returned &bpf_skc_to_mptcp_sock_proto, so this line is what takes
the helper away.

bpf_lsm_func_proto() and the BPF_PROG_TYPE_SYSCALL proto lookup both
fall back to tracing_prog_func_proto(). That means this affects sleepable
lsm.s programs, sleepable syscall programs, and sleepable
fentry/fexit/fmod_ret/iter programs.

Existing programs of those types that call bpf_skc_to_mptcp_sock() load
today. After this patch they will fail verification with an unknown
helper error.

The check only looks at prog->sleepable. Sleepable programs that wrap
the call in bpf_rcu_read_lock()/bpf_rcu_read_unlock() get rejected as
well.

The v8 changelog says "Restrict", but that text is below the --- line and
won't land in git. Could the commit body describe the new restriction,
the program types it affects, and the user-visible break?

[ ... ]

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index b9c6e5a615c8b..b4da188c52d50 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -3472,6 +3472,11 @@ static void __mptcp_init_sock(struct sock *sk)
>  	mptcp_pm_data_init(msk);
>  	spin_lock_init(&msk->fallback_lock);
>  
> +	/* the returned parent msk may be handed to lockless readers
> +	 * (bpf_skc_to_mptcp_sock()); free it after an RCU grace period
> +	 */
> +	sock_set_flag(sk, SOCK_RCU_FREE);

[Severity: Low]

Does this reader need SOCK_RCU_FREE on every msk?

Every ctx with a non-NULL ->conn already owns a reference on the parent:

- the MP_CAPABLE clone returns an msk with refcount 2
- the MP_JOIN path moves subflow_req->msk ownership to the ctx
- mptcp_subflow_create_socket() calls sock_hold() before publishing

With this patch, that reference is dropped only in
mptcp_subflow_free_ctx_rcu(). That happens after the ctx is unpublished
and a grace period has passed:

void mptcp_subflow_free_ctx_rcu(struct rcu_head *head)
{
	...
	if (conn)
		sock_put(conn);

	kfree(ctx);
}

So a reader that found the ctx under RCU can't see the msk freed before
it leaves its read-side section, even without SOCK_RCU_FREE.

This hunk, together with removing sock_reset_flag(nsk, SOCK_RCU_FREE)
from mptcp_sk_clone_init(), delays __sk_destruct for every MPTCP
connection by a grace period. It also undoes the reset added by
5e20087d1b67 ("mptcp: handle mptcp listener destruction via rcu"), which
limited RCU free to listener msks.

Could the commit message explain why the deferred sock_put() alone isn't
enough? Otherwise, could this part be dropped?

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
> +	}

[Severity: High]

Can this ordering still leave a teardown use-after-free for the
lockless BPF reader?

set_mask_bits() sets MPTCP_DELEGATE_DEAD before the ctx is unpublished.
If old had MPTCP_DELEGATE_SCHEDULED set, setting DEAD hands the ctx to
mptcp_napi_poll().

On the owned-by-user branch, NAPI only takes bh_lock_sock_nested(ssk)
and then does:

mptcp_napi_poll()
    status = set_mask_bits(&subflow->delegated_status,
                           BIT(MPTCP_DELEGATE_SCHEDULED), 0);
    ...
    if (status & BIT(MPTCP_DELEGATE_DEAD))
        call_rcu(&subflow->rcu, mptcp_subflow_free_ctx_rcu);

At that point icsk_ulp_data still points at the ctx and is_mptcp is
still 1.

Several callers own the ssk through lock_sock_nested() without holding
the slock, in preemptible process context:

- __mptcp_close_ssk() calling mptcp_subflow_free_ctx() directly when
  icsk_ulp_ops is NULL
- mptcp_subflow_drop_ctx()
- __tcp_close()->inet_csk_destroy_sock()->tcp_v4_destroy_sock()->
  tcp_cleanup_ulp()->subflow_ulp_release()

Suppose the owner is preempted between set_mask_bits() and
rcu_assign_pointer(). The grace period can end, and
mptcp_subflow_free_ctx_rcu() can then kfree(ctx) and sock_put(conn)
while icsk_ulp_data still points at the freed ctx.

A new reader in bpf_mptcp_sock_from_subflow(), reached through
bpf_skc_to_mptcp_sock(), or in MPTCP diag, would get the freed ctx from
rcu_dereference_check(). It would then do smp_load_acquire(&ctx->conn)
on freed memory and hand the BPF program a garbage mptcp_sock pointer.

Would moving the NULL store and the is_mptcp clear before
set_mask_bits(DEAD) close this window? The cmpxchg in set_mask_bits()
would then order the handoff.

> +
> +	/* A scheduled subflow is retired by mptcp_napi_poll(). */
>  	if (!(old & BIT(MPTCP_DELEGATE_SCHEDULED)))
> -		kfree_rcu(subflow, rcu);
> +		call_rcu(&subflow->rcu, mptcp_subflow_free_ctx_rcu);
>  }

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
>  
> +	mptcp_subflow_tcp_fallback(ssk, ctx);

[Severity: Low]

This isn't a bug, but the commit message doesn't mention two changes to
ULP teardown.

First, subflow_ulp_release() now always calls
mptcp_subflow_tcp_fallback(). That resets sk_data_ready,
sk_state_change, sk_write_space, sk_error_report and icsk_af_ops to the
TCP defaults. It does this even when the ctx is kept for an orphaned,
unaccepted subflow (release == false).

Second, mptcp_subflow_free_ctx() now clears icsk_ulp_data and is_mptcp
on every retirement path: ULP release, the direct call in
__mptcp_close_ssk(), and NAPI retirement. Before, only the fallback
path cleared them. The v8 changelog mentions this, but the commit body
does not.

The callback restore looks required now that ulp_data can become NULL,
because the subflow_* callbacks dereference mptcp_subflow_ctx() without
a NULL check. Could the commit message describe both changes?

Also, removing sock_put() left a stray blank line before the closing
brace of the if (sk) block.

>  	mptcp_subflow_ops_undo_override(ssk);
>  	if (release)
>  		mptcp_subflow_free_ctx(ctx);

[Severity: High]

Can this set icsk_ulp_data to NULL while softirq readers of an MPTCP
listener ssk are still running?

For disposable listener ssks, subflow_ulp_release() runs with
release == true through this chain:

mptcp_destroy_common()->__mptcp_close_ssk()->__tcp_close()->
    inet_csk_destroy_sock()->tcp_v4_destroy_sock()->tcp_cleanup_ulp()

With this patch, mptcp_subflow_free_ctx() now does:

	if (rcu_access_pointer(icsk->icsk_ulp_data) == subflow) {
		rcu_assign_pointer(icsk->icsk_ulp_data, NULL);
		WRITE_ONCE(tcp_sk(ssk)->is_mptcp, 0);
	}

Before the patch, icsk_ulp_data kept pointing at a ctx freed via
kfree_rcu(), which stayed valid for RCU readers already in flight.

TCP listeners are SOCK_RCU_FREE and are handled locklessly in softirq.
Several MPTCP handlers dereference mptcp_subflow_ctx(listener) without a
NULL check:

- tcp_conn_request()->subflow_v4_route_req()->subflow_check_req() reads
  listener->pm_listener and listener->request_mptcp
- tcp_check_req()->subflow_syn_recv_sock() calls
  listener->icsk_af_ops->syn_recv_sock
- mptcp_subflow_init_cookie_req() for syncookies, gated only by an
  earlier is_mptcp read
- tcp_child_process()->subflow_data_ready() reads subflow->conn right
  away

The new mptcp_subflow_tcp_fallback() call restores af_ops and callbacks
just before the NULL store. A reader may already have loaded the subflow
af_ops or callback and only load icsk_ulp_data afterwards, and nothing
orders the two.

Wouldn't such a reader now see NULL and oops in softirq?

Commit 5e20087d1b67 ("mptcp: handle mptcp listener destruction via rcu")
documents a race seen under KASAN between listener close and
subflow_data_ready() called from tcp_child_process(), so this concurrency
does happen in practice.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202120552.1973095-1-kalpan.jani%40mpiricsoftware.com
