Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111547;
	b=EA4VXup5kVerZOSIupU9rzAZOFaLMpr34VDj4VPftDrlIQjDluYHBZusX+QXhqfMDeqO
	 ns/vk3NLT3uyAL4gmIekAvGu6SU2zWnMfDQYzNnsVZxalPex+pdAgTNezmlkLfhVRRe8d
	 AhP4h8Uu+NjO0nXpG3ZSbf6qeK/g+b3oUV5iTNU564Tm996Wu8XgKfhy+s2P8z3BoPkmn
	 RnnpffrJHSYaj1OEtqQeu8W7PeGOfdKKEcGjtrNY7suUffYW6Lo8fqoZOSJZl4f5S1zJZ
	 vV/oA0+sE+1t0Y1NqsoDCJdCqSilvJqgqoS5vheAGA72Ws/5DaAhdyBiig0zwvMMLPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111547;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bN2Ch8ptUk7ssBMmNe4G/SclsRr6CR7wU4b5SiHlLlU=;
	b=5Mff5vhvaQ7ZXnRh21p4QnriPSnpwb92I74UzHaoWHh3oTt4WxHnwYHz1BPki1PWHcf0
	 UocyUp5ZLOhu/v8s30E77JpEDSiPEKrLxrWwcpS4lbZRlNXvDL7q8nWyo/+OH3jMY51Vr
	 RY8zTEswyGpR/ZkTu0jkXztNolP8AbxWVakJxpkkToSGsI7EHb0gbMAsSLIO3RfX9JaFI
	 ix7dNky0AwNsvtyezeyJ5Q3ZTsC/hg8mkGKQqeKhS2L5P3TjlubjYDXoJ/WchFYG/Vim2
	 VWGK3ibUnhxb4t+wtPFd5MrUJEKNgktA+Dt7jLDpNosSrTNojQb7rpmBCJAHr7SpsBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RC9CPDky;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C868606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RC9CPDky
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 235941F000D9;
	Thu, 24 Dec 2026 11:25:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798111547;
	bh=bN2Ch8ptUk7ssBMmNe4G/SclsRr6CR7wU4b5SiHlLlU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RC9CPDkyIv/SzAiCq4TC/yuMEk10PoRwRRNgFYx7AVsjZSCRudCqD4CFvLU4dxGbC
	 WtV8DFrVtUgIQzc33lDOqOFI3U9lutW6opE9KwwylUY+NxgpvvrFzAJtEl83nFMHfY
	 tWOiXOi/SdbGxHguRk+/4Sp1D5/R0fpmQVS13CQvbLS0v4jgGRxziTTI3ol/nKUDYQ
	 4alVAFrcQgofqr9XlqvADxoIMzDJajTbPlbOX8v71KV5QLF0GNwfBjErO8PBt92z2C
	 8ktlVWdSMH/WdbS2zFP+u/6EMhxbFZMOdlA1wnDFVENy5ge701e7ZB3dWUVGm6N8T9
	 Ll2Po9zZ2IWiQ==
Message-ID: <sashiko-outbox-287239@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v9 06/19] mptcp: pm: userspace: no ID0
 exception for RM_ADDR
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-6-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
 <20261224-mptcp-pm-userspace-id0-case-v9-6-b2d3d2611e5b@kernel.org>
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
Date: Thu, 24 Dec 2026 11:25:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mptcp: ignore add_id0 failure and TOCTOU in
  mptcp_pm_userspace_get_local_id()
- [Medium] mptcp: mptcp_pm_has_subflow_saddr() misses or spuriously
  sends RM_ADDR(0)
- [Medium] mptcp: unauthenticated MP_JOIN SYN resurrects removed ID0
  without rollback
--

commit a68def1c4601d1f7b2c9097b3e13a934023f142b
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: no ID0 exception for RM_ADDR

This commit removes the special-case ID 0 removal helper from
mptcp_pm_nl_remove_doit() so ID 0 is deleted from the local address list
like any other ID. It also routes userspace PM local ID lookups for the
initial address through mptcp_pm_userspace_get_local_id(), re-adding ID 0
if it was previously removed.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 35bcbd2deef78..e9b945f3d8574 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -162,6 +162,7 @@ static int mptcp_pm_userspace_get_local_id(struct mpt=
cp_sock *msk,
>  					   struct mptcp_pm_addr_entry *skc)
>  {
>  	struct mptcp_pm_addr_entry *entry;
> +	struct mptcp_addr_info msk_local;
>  	int id;
> =20
>  	spin_lock_bh(&msk->pm.lock);
> @@ -172,6 +173,13 @@ static int mptcp_pm_userspace_get_local_id(struct mp=
tcp_sock *msk,
>  	if (id !=3D -1)
>  		return id;
> =20
> +	/* Initial address used again after having been removed: same ID */
> +	mptcp_local_address((struct sock_common *)msk, &msk_local);
> +	if (mptcp_addresses_equal(&msk_local, &skc->addr, false)) {
> +		mptcp_pm_userspace_add_id0(msk, (struct sock *)msk);
> +		return 0;
> +	}
> +
>  	/* Same ID for all the subflows using this address */
>  	skc->addr.port =3D 0;

[Severity: Medium]
Should mptcp_pm_userspace_get_local_id() propagate errors from
mptcp_pm_userspace_add_id0() and avoid dropping msk->pm.lock between the
lookup and the insert?

mptcp_pm_userspace_add_id0() discards the return value of
mptcp_userspace_pm_append_new_local_addr(), so this path always returns 0.
If ID 0 was removed and userspace bound ID 0 to another IP (IP2) via
MPTCP_PM_CMD_SUBFLOW_CREATE, an incoming MP_JOIN on the initial IP (IP1)
misses the lookup, hits -EINVAL on the ID collision in append, and still
returns 0. Two different local IPs then share local_id 0, and if the IP2
subflow closes, MPTCP_PM_CMD_REMOVE(0) checks mptcp_pm_has_subflow_saddr()
against IP2 and skips sending RM_ADDR(0) for the active IP1 subflow.

Discarding -ENOMEM from sock_kmemdup() also leaves an active local_id 0
subflow with no ID 0 entry in userspace_pm_local_addr_list, so later
MPTCP_PM_CMD_REMOVE(0) fails with -EINVAL. Likewise, -EINVAL from
MPTCP_PM_DESTROYING during teardown is ignored instead of rejecting the
MP_JOIN.

Because subflow_token_join_request() calls mptcp_pm_get_local_id() without
lock_sock(msk), dropping msk->pm.lock before mptcp_pm_userspace_add_id0()
also opens a TOCTOU race with netlink PM commands:

CPU0 (MP_JOIN softirq)              CPU1 (netlink)
subflow_token_join_request()
  mptcp_pm_userspace_get_local_id()
    spin_lock_bh(&msk->pm.lock)
    lookup(skc->addr) -> NULL
    spin_unlock_bh(&msk->pm.lock)
                                    mptcp_pm_nl_announce_doit()
                                      append({msk_local, port P, id N})
    mptcp_pm_userspace_add_id0()
      append({msk_local, port 0, id 0})  <-- inserts spurious ID 0
    return 0;                            <-- should have been ID N

Because mptcp_userspace_pm_append_new_local_addr() compares ports strictly,
the port 0 insert does not conflict with the concurrently announced port P
entry and inserts a spurious ID 0 entry instead of returning ID N.
Performing the lookup and insertion under a single msk->pm.lock critical
section and propagating append errors would address both issues.

[Severity: Medium]
Can an unauthenticated MP_JOIN SYN resurrect a removed ID 0 entry without
creating a subflow?

subflow_check_req() calls subflow_token_join_request() ->
mptcp_pm_get_local_id() before port authorization
(mptcp_pm_announced_has_ssk()), syncookie checks, and 3WHS HMAC
validation. Neither the -EPERM error paths in subflow_check_req() nor
subflow_req_destructor() roll back the entry inserted by
mptcp_pm_userspace_add_id0().

A single rejected or unauthenticated SYN with MP_JOIN targeting the
initial IP therefore re-inserts ID 0 into userspace_pm_local_addr_list
and charges sk->sk_omem_alloc without notifying userspace, causing later
MPTCP_PM_CMD_ANNOUNCE or MPTCP_PM_CMD_SUBFLOW_CREATE calls reusing that
address or ID 0 to fail with -EINVAL.

[ ... ]

> @@ -349,11 +326,6 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, str=
uct genl_info *info)
> =20
>  	sk =3D (struct sock *)msk;
> =20
> -	if (id_val =3D=3D 0) {
> -		err =3D mptcp_userspace_pm_remove_id_zero_address(msk);
> -		goto out;
> -	}
> -
>  	lock_sock(sk);
> =20
>  	spin_lock_bh(&msk->pm.lock);

[Severity: Medium]
Does routing ID 0 removal through mptcp_userspace_pm_remove_addr_entry()
cause regressions with spurious or missed RM_ADDR(0) signals?

Previously, mptcp_userspace_pm_remove_id_zero_address() checked for a
subflow with READ_ONCE(subflow->local_id) =3D=3D 0. Now
mptcp_userspace_pm_remove_addr_entry() relies on
mptcp_pm_has_subflow_saddr(msk, &entry->addr), which iterates
msk->conn_list without skipping closing or TCP_CLOSE subflows and without
checking subflow->local_id.

When msk->first closes while another subflow keeps msk alive,
__mptcp_close_ssk() leaves msk->first on msk->conn_list. If msk->first was
bound (SOCK_BINDADDR_LOCK preserves skc_rcv_saddr across tcp_disconnect())
or was closed via MPTCP_PM_CMD_SUBFLOW_DESTROY (where close_event_done
prevents tcp_disconnect() when reaching TCP_CLOSE), its local IP remains
set and MPTCP_PM_CMD_REMOVE(0) matches the dead subflow and sends a
spurious RM_ADDR(0).

Because the ID 0 entry has port 0, mptcp_pm_has_subflow_saddr() also
ignores ports and matches an active subflow using the initial IP with a
specific port and a different local ID, sending a spurious RM_ADDR(0) even
after msk->first is gone. Conversely, if ID 0 is removed and later
re-added with another IP or 0.0.0.0 while an active subflow has local_id 0
on the routed initial IP, mptcp_pm_has_subflow_saddr() fails to match it
and silently skips RM_ADDR(0).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mptcp-pm-u=
serspace-id0-case-v9-0-b2d3d2611e5b@kernel.org?part=3D6
