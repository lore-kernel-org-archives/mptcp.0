Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215040;
	b=Xlb1d2JDjklz1TqxBmPhViEfNjUfjJqJ1B1v2J2HlWfqek6oapIxiVi8gO+CPMHzA+Yt
	 +in9VezNKZyidvo0F+azU8j5YfkwcO9akrAOV8VONXryP3O/OYf2dQkY4/z7CEM8PtD00
	 78c8Dtv/rw8V7dUBXmfb4UCwsZcA/yEXR/sz82UhznmY0d/SlQWXME/ACxoh0tYdLqbRD
	 qcnfV/XbW3/LV1QQYYSwy/+t4VYPDfMV36Buu6o3NcM/7n46YjmzVwYAnV/OvVO1CcQmr
	 4IAYscT0KoJZ6eVECLF64wcMWIYuuJX12P57KzfumIfo7FlUWX+7+wp/ucKS3sHH5kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215040;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+1AT824y/DSpzkCekBM42qNWqy0hYKpO/+C31Nfsg1U=;
	b=aG/5Nqf3VIEHcPOu5aN7Dnukrxtc2MYryjBJ988tdaCQO3A1W+ai1BGvZjmmuxcapZgP
	 JfUUfdQnukt9OmLYCnjX+nUQG34nTPe2/d4feOoB2t5Hrzd3Q+VLNUt2qPnRLPzwI5M5C
	 CIGsUYlOsCYg4UlcsKBMfKBuHcG+1vgwDLDofKPodJSOlf9Hekjn5o8IA0gzpDVtVbmnR
	 N3QyBpL7koOlniYoEotBexN9BkwnmnPQ/YPvwsY4u5rgQxNOfjr1AtxEyb5BaSIIY0asn
	 RTX+UxmaKXfoR6lTL3gU6edBBESP4bj4PD/dQiduEOBYjwXECeq/ep6pafi1MW+7BzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNVKeZaQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806BF606A325
	for <mptcp@lists.linux.dev>; Wed,  2 Dec 2026 12:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNVKeZaQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 116E91F000C1;
	Wed,  2 Dec 2026 12:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796215040;
	bh=+1AT824y/DSpzkCekBM42qNWqy0hYKpO/+C31Nfsg1U=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jNVKeZaQCFtu1NWmVwXHoX9tqFy5gCy5iK4p+8UxwcbnH9s7pDJhukGLYNQcRo/Vl
	 u305+BnxZVtcLjf6JXMKjTummVaaBcVzDWKMPhMCxn4izZhziSSWw7ZG2YkSWX5ixA
	 xYBGuVgw/gWyz5K8mBIa8MsJxYVgx5oZwXUOzromzofFWZmMCYYPBCwT76U34YLvgc
	 ZZJAYnUJwsNRr0j/M66/BB9QMvqZBkBvawikfoUuIzDZBgT1c0aNA8tR5sOmsCD6G+
	 LcJ5+1lPCB97DxTjFN2Jk3CA+3mR6st668LBWWk4LDy24PxKfSaYRdpBB4Vh45stIA
	 BVN0Dn4Qcqejw==
Message-ID: <sashiko-outbox-245731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v8] mptcp: bpf: fix NULL deref and UAF in
 bpf_mptcp_sock_from_subflow()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kalpan Jani" <kalpan.jani@mpiricsoftware.com>, mptcp@lists.linux.dev
In-Reply-To: <20261202120552.1973095-1-kalpan.jani@mpiricsoftware.com>
References: <20261202120552.1973095-1-kalpan.jani@mpiricsoftware.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 12:37:19 +0000
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mptcp: NULL deref in listener RCU callbacks on close clearing
  icsk_ulp_data
- [Medium] mptcp: race in mptcp_subflow_free_ctx() retires ctx before
  clearing ulp_data
--

commit 2920297291ae75033b2c3766c517dafe93d8a3a6
Author: Kalpan Jani <kalpan.jani@mpiricsoftware.com>

mptcp: bpf: fix NULL deref and UAF in bpf_mptcp_sock_from_subflow()

This commit fixes race conditions in bpf_mptcp_sock_from_subflow() by
loading the subflow context under RCU, pairing smp_store_release() and
smp_load_acquire() on ctx->conn, setting SOCK_RCU_FREE on parent MPTCP
sockets, and deferring the parent socket reference release to an RCU
callback.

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
Can setting BIT(MPTCP_DELEGATE_DEAD) before clearing icsk->icsk_ulp_data
allow mptcp_napi_poll() to start the RCU grace period while subflow is
still published in icsk->icsk_ulp_data?

__mptcp_close_ssk() calls mptcp_subflow_free_ctx() in preemptible process
context holding lock_sock_nested(ssk), which sets ssk->sk_lock.owned but
does not hold ssk->sk_lock.slock.  If the subflow was previously queued on
the delegated list, mptcp_napi_poll() on another CPU sees
sock_owned_by_user(ssk) and retires the context as soon as it sees
BIT(MPTCP_DELEGATE_DEAD):

CPU0                                  CPU1
__mptcp_close_ssk()
  lock_sock_nested(ssk, ...)
  mptcp_subflow_free_ctx(subflow)
    set_mask_bits(...,
      BIT(MPTCP_DELEGATE_DEAD))
    <preempted>
                                      mptcp_napi_poll()
                                        bh_lock_sock_nested(ssk)
                                        /* sock_owned_by_user(ssk) is true =
*/
                                        status =3D set_mask_bits(...,
                                          BIT(MPTCP_DELEGATE_SCHEDULED), 0)
                                        bh_unlock_sock(ssk)
                                        call_rcu(&subflow->rcu,
                                          mptcp_subflow_free_ctx_rcu)
                                      /* RCU grace period elapses */
                                      mptcp_subflow_free_ctx_rcu()
                                        sock_put(conn)
                                        kfree(subflow)
                                      bpf_mptcp_sock_from_subflow(ssk)
                                        ctx =3D rcu_dereference(
                                          icsk->icsk_ulp_data)
                                        smp_load_acquire(&ctx->conn)
                                          <-- use-after-free
    rcu_assign_pointer(
      icsk->icsk_ulp_data, NULL)

Clearing icsk->icsk_ulp_data and tcp_sk(ssk)->is_mptcp before setting
BIT(MPTCP_DELEGATE_DEAD) would ensure the context is unpublished before
either path can queue call_rcu().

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
Does clearing icsk->icsk_ulp_data in mptcp_subflow_free_ctx() during
subflow_ulp_release() cause a NULL pointer dereference when a listening
MPTCP socket is closed concurrently with incoming TCP traffic?

On TCP ingress, listener callbacks such as subflow_syn_recv_sock(),
subflow_check_req(), and subflow_data_ready() run under rcu_read_lock()
without holding the listener socket lock, which is why 5e20087d1b67
("mptcp: handle mptcp listener destruction via rcu") kept icsk_ulp_data
and the listener context valid across an RCU grace period.  Because
inet_csk_destroy_sock() runs synchronously inside __tcp_close(),
subflow_ulp_release() now resets the listener's callbacks and clears
icsk->icsk_ulp_data to NULL while an in-flight RCU reader is already
inside a subflow callback:

CPU0 (softirq, RCU read lock)         CPU1 (process context)
tcp_v4_rcv()
  tcp_check_req()
    /* loads icsk_af_ops->syn_recv_sock
     * (subflow_syn_recv_sock)
     */
                                      __mptcp_close_ssk(listener_ssk)
                                        __tcp_close(listener_ssk, 0)
                                          inet_csk_destroy_sock()
                                            tcp_cleanup_ulp()
                                              subflow_ulp_release()
                                                mptcp_subflow_free_ctx()
                                                  rcu_assign_pointer(
                                                    icsk->icsk_ulp_data,
                                                    NULL)
    subflow_syn_recv_sock(sk, ...)
      listener =3D mptcp_subflow_ctx(sk)
      /* listener is NULL */
      listener->icsk_af_ops->syn_recv_sock(...)
        <-- NULL pointer dereference

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202120552.1973=
095-1-kalpan.jani@mpiricsoftware.com?part=3D1
