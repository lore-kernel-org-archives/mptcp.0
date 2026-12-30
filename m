Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657737;
	b=VVfZTqzN/p7ePL7j2+UglWUzjcgHuGdL/Jre66goFPzw93syhG4+dV77disC1txrFwma
	 Zi8wAYOhNshF4LS82cyLN70jPRe44Ft2aBJG48IDhR903Lbv0XttO8uiCjLtVC9OXVvXm
	 /WNIMUQfZL08jYvK5/nv1a3llWxL3IHj4YIwohPRNVWfTHDza0FPZhTy0FfM6cgF+e5YI
	 Ud+41Tyx+bvhHWm3py6o1yufJvHzigcYYhfO/8dXOtkOvoyGCA/1We7t9/M4eCzCR74tr
	 /cq4BcaIA08YKaGrqT6/81J71Rbvkd9YaJ5siKBuahMLwQJADrgHn9unVvOwQyBHdig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657737;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XRUFIr81cf8jEeu+kT/CVIN6E32k/jmXdkBPAOr5IpM=;
	b=dbc4ozAkV5q3JS3BJeW2jhsVHsh92GHdop9l97IUG/0bTu2V6J9SlmHws+pROFEYNecQ
	 /gRHiTHJuSYYX0cAupoOnmc3Essm4GdXBUqzOk2+Ug6Ybw+Oe0JHxdcfG7jgAmvQ3+Gfp
	 ciEN+I3wfeIjgBer0BW1HnUC637pNv7oTuRs1JpBvLfA8a3EyRhvFRAaq1BtX4ecKshDm
	 e97UUdAgbWwafInM6UMQcZ6Unzmm7Lf0uWJE07y/762mmgyzFG8sqGzXEwp639qyDCzF3
	 psN4WxDG3+QaJAuu1wJhgz5eshmy93FK9i2A3ALGdQrgvaxLczHX06RkBhvBtDJ3gyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKZw017N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AFE606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 19:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKZw017N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F96D1F000DA;
	Wed, 30 Dec 2026 19:08:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657736;
	bh=XRUFIr81cf8jEeu+kT/CVIN6E32k/jmXdkBPAOr5IpM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EKZw017NE5bDaeosdU2/8vFFkbRqSRHYSAC4Nfm2Ix5QCAJQDNgMzr8RVTJjY5hfl
	 Cf6PWaAdBOuT+jkn15aJrrdEL5D5YkISoqMwo4pv+jnC32X31CrXUR/CXayUx++tye
	 am0Jvqrv8YoN1WxrJO0FJEYxJphhm56W0oBNKKqAnvH9tTqG/eY1KwWSsjJxFrZEFF
	 e85m3YnSSCPBmStcwVCK/tDMPVcVgQm9GKoiPhXDOoBZyG2KY8WwQvfmPxxJj/Re9d
	 WoghTDNxEHOV5SKUFOngIU+1GxFNvBOu4T0BG8fPn3tcCOmQSokG1rFixB2mXqBTF5
	 Vky/BHDAkinxw==
Message-ID: <sashiko-outbox-293243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v11 07/21] mptcp: pm: userspace: no ID0
 exception for RM_ADDR
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-7-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
 <20261230-mptcp-pm-userspace-id0-case-v11-7-22f201fcdea3@kernel.org>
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
Date: Wed, 30 Dec 2026 19:08:56 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] mptcp: retried mptcp_connect() leaks ID 0 entry on
  tcp_connect() failure
- [Medium] mptcp: unauthenticated MP_JOIN SYNs mutate userspace PM ID 0
  address state
- [Medium] mptcp: data race between mptcp_local_address() and
  mptcp_copy_inaddrs()
- [Medium] mptcp: mptcp_pm_has_subflow_saddr() ignores local_id when
  removing ID0
--

commit b2600b5f9b1304e8dce651ae5c057f304edbc486
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: no ID0 exception for RM_ADDR

This commit removes the special-case ID 0 removal path in the userspace
path manager so that ID 0 is handled through the local address list like
other IDs.  It also stops returning ID 0 early in mptcp_pm_get_local_id()
for the userspace PM, allowing ID 0 to be reallocated for the initial
address if it is free.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index e67fe5d9b63ed..7eddf0c2d744d 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -1059,11 +1059,12 @@ int mptcp_pm_get_local_id(struct mptcp_sock *msk,=
 struct sock_common *skc)
>  		return -1;
> =20
>  	/* The 0 ID mapping is defined by the first subflow, copied into the msk
> -	 * addr
> +	 * addr. With the userspace PM, it is in the list of local addresses.
>  	 */
>  	mptcp_local_address((struct sock_common *)msk, &msk_local);
>  	mptcp_local_address((struct sock_common *)skc, &skc_local.addr);
> -	if (mptcp_addresses_equal(&msk_local, &skc_local.addr, false))
> +	if (mptcp_addresses_equal(&msk_local, &skc_local.addr, false) &&
> +	    !mptcp_pm_is_userspace(msk))
>  		return 0;

[Severity: Medium]
Can skipping the early return 0 here leak an ID 0 entry in
userspace_pm_local_addr_list when a retried mptcp_connect() fails?

After mptcp_disconnect(), mptcp_subflow_ctx_reset() resets msk->first's
local_id to -1 while msk retains its previous local address.  On a
subsequent mptcp_connect() over that same IP, tcp_connect() calls
subflow_rebuild_header() -> subflow_chk_local_id() ->
mptcp_pm_get_local_id(), which now inserts an ID 0 entry into
userspace_pm_local_addr_list before SYN allocation.

If tcp_connect() then fails (for example with -ENOBUFS in
tcp_stream_alloc_skb()), the error path in mptcp_connect() resets the
subflow context without removing the newly inserted entry.  The stale ID 0
entry stays charged to sk_omem_alloc until disconnect or close, and if a
later connect() succeeds over a different local IP,
mptcp_pm_userspace_add_id0() fails with -EINVAL because ID 0 is already
taken.

[Severity: Medium]
Could an unauthenticated MP_JOIN SYN now re-insert ID 0 into
userspace_pm_local_addr_list after the daemon has removed it?

subflow_check_req() calls subflow_token_join_request() ->
mptcp_pm_get_local_id() before checking port authorization
(mptcp_pm_announced_has_ssk()) or validating the 3rd-ACK HMAC.  With the
early return 0 skipped for the userspace PM, a rejected MP_JOIN SYN to the
initial local IP now allocates and inserts an entry via
mptcp_userspace_pm_append_new_local_addr() with no rollback.

This lets a remote peer knowing the connection token permanently re-insert
ID 0 for the initial address (blocking the daemon from reassigning ID 0
with -EINVAL), or allocate a new non-zero ID and increment
msk->pm.local_addr_used if ID 0 was already reassigned.

[ ... ]

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 959b53a90b5ad..150fe25810b54 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -93,8 +93,15 @@ static int mptcp_userspace_pm_append_new_local_addr(st=
ruct mptcp_sock *msk,
>  		unsigned int id;
> =20
>  		if (!entry->addr.id && needs_id) {
> -			id =3D find_next_zero_bit(id_bitmap,
> -						MPTCP_PM_MAX_ADDR_ID + 1, 1);
> +			struct mptcp_addr_info msk_local;
> +
> +			/* ID 0: only for the initial address, if still free */
> +			mptcp_local_address((struct sock_common *)msk, &msk_local);
> +			if (!mptcp_addresses_equal(&msk_local, &entry->addr, false))
> +				__set_bit(0, id_bitmap);
> +
> +			id =3D find_first_zero_bit(id_bitmap,
> +						 MPTCP_PM_MAX_ADDR_ID + 1);

[Severity: Medium]
Is this mptcp_local_address() call safe against a data race with
mptcp_copy_inaddrs()?

mptcp_userspace_pm_append_new_local_addr() holds only msk->pm.lock, not
lock_sock(msk), while mptcp_connect() holds only lock_sock(sk) when it
writes msk's local address fields after publishing the token:

CPU0                              CPU1 (<softirq>)
mptcp_connect()
  lock_sock(sk)
  mptcp_token_new_connect(ssk)
  ssk->sk_prot->connect(...)
                                  subflow_token_join_request()
                                    mptcp_token_get_sock(...)
                                    mptcp_pm_get_local_id()
                                      ...
                                      spin_lock_bh(&msk->pm.lock)
  mptcp_copy_inaddrs(sk, ssk)
    msk->sk_v6_rcv_saddr =3D ...      mptcp_local_address(msk, &msk_local)
                                      <-- data race

Besides a KCSAN data race and possible torn read of the 16-byte
sk_v6_rcv_saddr, reading an uninitialized msk_local sets bit 0 in
id_bitmap and assigns a non-zero ID to the initial address, causing
mptcp_pm_userspace_add_id0() to fail with -EINVAL.

[ ... ]

> @@ -344,11 +320,6 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, str=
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
Does falling through to mptcp_userspace_pm_remove_addr_entry() send a
spurious RM_ADDR for ID 0 when another subflow shares the initial IP?

The removed mptcp_userspace_pm_remove_id_zero_address() checked
subflow->local_id =3D=3D 0, whereas mptcp_pm_has_subflow_saddr() ignores
local_id and skips port comparison when entry->addr.port is 0.  If
msk->first is in TCP_CLOSE while a port-specific subflow with a non-zero
local_id is open on the same IP, removing ID 0 falsely matches that
subflow and queues RM_ADDR(0).

If that subflow is not active for transmission (for instance in
TCP_SYN_SENT or TCP_FIN_WAIT1), MPTCP_RM_ADDR_SIGNAL remains pending with
ID 0, so a subsequent MPTCP_PM_CMD_REMOVE drops its RM_ADDR in
mptcp_pm_remove_addr() and a later MP_JOIN reassigned ID 0 can be closed
immediately.  Checking subflow->local_id =3D=3D entry->addr.id in userspace=
 PM
removal would avoid matching unrelated subflows on the same IP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mptcp-pm-u=
serspace-id0-case-v11-0-22f201fcdea3@kernel.org?part=3D7
