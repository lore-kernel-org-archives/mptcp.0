Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547137;
	b=BG7NkPfkfl1w0IrtL4zKYcs9uzHNdVUkm1wfoo9d9QhrjmlC1U1NX3twlhj+aeH7XDzn
	 lYBcXTbo2XnqHsJOI0SJKfEh7TKArdTDYPubYHVBOwKrB5htxgpkECf5wbPcLookCYI9d
	 6H7k/k+lkG6PH5fHPmDsMoyyHgxZLdMEFw2ePdx4+51hoI+KlNRi6dubu174jFIie9QLi
	 cy1RSEkAAKmA2hMU0hY+zflSMPRXuPQ5w/ls7P5HIqyZDTRINUINmDAk5Xk8WTbAynub4
	 LpWc5a4ghaYs8EHTIGVtnQyXBZayyAWwWn1SguOkMmRbYvAEoyohhGH3jLnnnhASE1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547137;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9PbHDrA69TiZL97LxvgZ3Xw8FEa2RnZ4z2Y7UnGNaEU=;
	b=25edOWa46mEpsdl/b46VgjzRJ8sFg61AMemqnBKETQ1cUYdYvLkXj1Sqw05Zh0E/ubBc
	 2NcyJSk+6yTZe1Ew+WQILLeBtJDrzwAeeZhEXqZdsv8Cib1EdddILSDnghBvYZVW2s5+v
	 SacZ/S7+Nyka6GSbrE/uffmVpeVmil8QyUzhJaH+8+Zp/vA3HpTWNKsr7mQyKM3ELAeQc
	 qS/ItfSzVVkEzqoNfcrG/Wd+vvd52tZhMotjFqEDYG2qH6YQAeLW0LUmubplLPnFN/ft+
	 WUZPf1P2J5pmfympjZxPwxo8QfkJBjJMt1v77hdD1oUCZPHMuus67hBjtZpG2YjcoHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bYPKChQ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA46606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bYPKChQ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CBB41F000DA;
	Tue, 29 Dec 2026 12:25:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798547137;
	bh=9PbHDrA69TiZL97LxvgZ3Xw8FEa2RnZ4z2Y7UnGNaEU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bYPKChQ4QXHRdNyfZpnIYShOA10IZNGTHMNvealKLCzgBlF+toJN3VcSCkFYbtVru
	 o9kCwGwwzt81ll/xnrucWLRC8vWN7BUt0zhIHJKLQuFJF3v4jg06ubqnEqg8Y4Hb+h
	 5BuOxNnId6v61j/vC4Tohdc9rEIG1K1Wwjox0qSRdcy2ZdXhukTfJnAYRDbEG/lM67
	 +VX+Rbnkk88lIRrS1rD93mPEyNKsrMa3NAZIAtP0SE7mBlVAyaMxwgYM7moYZITUF+
	 eOfM6/Lyhf+3WFN6n4YJF+Gk6pRXUDIqk3cxhvtE2A1Mh29SFPGKFwrDSO65fl0i7s
	 vHt2yIsKoHoHw==
Message-ID: <sashiko-outbox-291512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v10 06/19] mptcp: pm: userspace: no ID0
 exception for RM_ADDR
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-6-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
 <20261229-mptcp-pm-userspace-id0-case-v10-6-446ff86ebfbd@kernel.org>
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
Date: Tue, 29 Dec 2026 12:25:36 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mptcp: spurious RM_ADDR(0) via mptcp_pm_has_subflow_saddr()
- [Medium] mptcp: lock-drop TOCTOU race in
  mptcp_pm_userspace_get_local_id()
- [Low] mptcp: mptcp_pm_userspace_get_local_id() falls through on
  -ENOMEM
--

commit 47ae0119ea9631624fd75377a574ffd6aa079753
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: no ID0 exception for RM_ADDR

This commit removes the special-case ID 0 removal path in the userspace
path manager so ID 0 is deleted through the regular local address list,
and routes initial-address local ID lookups through
mptcp_pm_userspace_get_local_id().

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 35bcbd2deef78..3d3fe88abf146 100644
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
> @@ -172,6 +173,12 @@ static int mptcp_pm_userspace_get_local_id(struct mp=
tcp_sock *msk,
>  	if (id !=3D -1)
>  		return id;
> =20
> +	/* Initial address used again after a removal: same ID, if still free */
> +	mptcp_local_address((struct sock_common *)msk, &msk_local);
> +	if (mptcp_addresses_equal(&msk_local, &skc->addr, false) &&
> +	    !mptcp_pm_userspace_add_id0(msk, (struct sock *)msk))
> +		return 0;
> +
>  	/* Same ID for all the subflows using this address */
>  	skc->addr.port =3D 0;

[Severity: Medium]
Can dropping msk->pm.lock between mptcp_userspace_pm_lookup_addr() and
mptcp_pm_userspace_add_id0() race with a concurrent netlink announcement
and assign the wrong local_id?

subflow_token_join_request() calls mptcp_pm_get_local_id() in softirq
without lock_sock(msk), leaving msk->pm.lock as the only lock protecting
userspace_pm_local_addr_list.  After ID 0 has been removed, a concurrent
MPTCP_PM_CMD_ANNOUNCE for the initial IP on a specific port P1 can slip
into the unlocked window:

CPU0 (softirq)                        CPU1 (netlink)
subflow_token_join_request()
  mptcp_pm_userspace_get_local_id()
    spin_lock_bh(&msk->pm.lock)
    lookup({msk_ip, P1}) -> NULL
    spin_unlock_bh(&msk->pm.lock)
                                      mptcp_pm_nl_announce_doit()
                                        append({msk_ip, P1, id=3DN})
    mptcp_pm_userspace_add_id0()
      append({msk_ip, 0, id=3D0})       <-- misses P1, inserts ID 0

Because mptcp_userspace_pm_append_new_local_addr() compares addresses
with use_port=3Dtrue, the port-0 entry does not match port P1, so it
inserts a spurious ID 0 entry and returns 0 instead of N.  The same
unlocked gap before the fallback append can allocate a duplicate implicit
ID instead of N.

Keeping the lookup, ID 0 insertion, and fallback allocation under a
single spin_lock_bh(&msk->pm.lock) critical section would close both
windows since none of those paths sleep.

[Severity: Low]
Should -ENOMEM from mptcp_pm_userspace_add_id0() be returned directly
instead of falling through to mptcp_userspace_pm_append_new_local_addr()?

Any non-zero error from mptcp_pm_userspace_add_id0() currently falls
through to the needs_id=3Dtrue append, which searches for a free ID
starting at 1.  If transient memory or optmem pressure clears between the
two calls, the initial address gets a non-zero implicit ID (and
increments local_addr_used) even though ID 0 is free.

[ ... ]

> @@ -349,11 +325,6 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, str=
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
With the ID 0 special case removed, can mptcp_pm_nl_remove_doit() send a
spurious RM_ADDR(0) when no active subflow uses ID 0?

Previously, mptcp_userspace_pm_remove_id_zero_address() checked for a
subflow with subflow->local_id =3D=3D 0.  Now ID 0 removal falls through to
mptcp_userspace_pm_remove_addr_entry() -> mptcp_pm_has_subflow_saddr()
with entry->addr.port =3D=3D 0, which scans msk->conn_list without checking
subflow->local_id or socket state and ignores ports when saddr->port is
0.

When a bound initial subflow (msk->first) closes, __mptcp_close_ssk()
keeps it on msk->conn_list while msk is alive, and
inet_bhash2_reset_saddr() preserves skc_rcv_saddr because
SOCK_BINDADDR_LOCK is set even though local_id was reset to -1.  Removing
ID 0 then matches the dead msk->first and transmits an unsolicited
RM_ADDR(0).  It also falsely matches an active non-ID0 subflow sharing
the initial IP on another port.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-mptcp-pm-u=
serspace-id0-case-v10-0-446ff86ebfbd@kernel.org?part=3D6
