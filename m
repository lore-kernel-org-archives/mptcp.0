Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852035;
	b=s/uKMKxjMwvquvDcQkv+FoznIrw7F+9VzCBwDcmTMc3aARRJZZ0zPnVRJuhR48mXxBfu
	 L88srImc7662VkhjobnazWpdlllk/PyD9n6Go6jIh5E8Sb8vSfqc5SRooQATjCifAeZIK
	 5CfxgInks2IjIRejhv1ZLv3ePpoBY/W8vUjR+r624E0vURaVK1VUeJ1Xxp89v0NnevgoI
	 weJQQbdgWq1SE+PkocFtrRK1y+KxyNXGYsrTpI43RK2ddEqbb9AHr2HveeAuCVxM+ZuOg
	 GZv4nnLkq5pLQ6cJdou2Kzn5umIXCBP5wgX9bg7IxpqoeMKyfiG8tI7xOr4WKK3RAzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852035;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BeUbM3aQ9VI5zUC0YFC+gIYN2JtmBrK1r6PjIySmTP4=;
	b=EPSntNIkIP3xycxC8RqTlAMuZRErNAQ6uTCt+dlTXNjvPHpENeHZv9TnQ4u+AJGkG6+T
	 Wk4Dt9r0CuWVNLOrFCpBNh0Fy6yF/G0L/KJgx6BMWHy9A9V3zncLEUSia/bmQqShH1xf6
	 BeAeChKVVWOZ/Fwe0GXFL8wnm2zwMAJi6aSfUcyhzgiWLOflDAgRinp20/vZf42NTNLHN
	 TwCS/IsuIKI3eTwEFg9xzQsruQUdVpZLXmOHYRRFhE61QAFQsmLlcKY/kjJkXM/k4TDUP
	 X8LLW6tmj4ejJPXJ+7pCoSFwaq+YJZYezctvIVUeT0yjpWV0HTZyb0LCO4jOhD7R/3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrFlD5M3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCA3606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrFlD5M3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 756CC1F000D9;
	Mon, 21 Dec 2026 11:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797852035;
	bh=BeUbM3aQ9VI5zUC0YFC+gIYN2JtmBrK1r6PjIySmTP4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZrFlD5M3Dug5zHPEdWpw4o8V2C/cCNBFJLAtsGjEdKaMebfawuP7g6KA7RrXnVVXr
	 /fI0RZkBkT0LsyK03iZ9EKEMjT3rhYiKt0yye/mIp+p0Sbf/rUDtlWJGve4PzlizqK
	 SBWBGOHUmjEvYt77EBx7JyRmdgZIY9/yUwTYJMyJkjPkR2NC/1BnqZ1Njy4Iz2OXv9
	 MB9+ymWDqnlT2TpECW8O95GtqrUUMgBb4hOahsD9XdKliATIPb0dlv4YmA/pH89rUN
	 nP3HIht8g/WknlQfuOSZHWkO2DN9ristvDPLMO7hGYAa5VxVqssURevnMsf+XHWkAs
	 fH+tm8CsusTHA==
Message-ID: <sashiko-outbox-281536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v7 06/15] mptcp: pm: userspace: no ID0
 exception for RM_ADDR
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-6-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
 <20261221-mptcp-pm-userspace-id0-case-v7-6-afe925038cce@kernel.org>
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
Date: Mon, 21 Dec 2026 11:20:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: removing ID 0 can delete another ID from anno_list
- [Medium] mptcp: mptcp_pm_has_subflow_saddr() misses or spuriously
  sends RM_ADDR(0)
--

commit d0723f949f87bf348cf0f31ef7ba9b8c0a1219a9
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: no ID0 exception for RM_ADDR

This commit removes the special-case ID 0 removal helper from
mptcp_pm_nl_remove_doit() so that ID 0 is handled through the generic
local address list and mptcp_userspace_pm_remove_addr_entry() path.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index fd460e7385c42..b2f36daf16166 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -351,11 +320,6 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, str=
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
Can removing ID 0 now delete a different non-zero ID from msk->pm.anno_list?

Routing ID 0 through mptcp_userspace_pm_remove_addr_entry() calls
mptcp_pm_announced_remove() -> mptcp_pm_announced_del_timer() with check_id
false, so mptcp_pm_announced_lookup() matches only on IP and port.

During active connect(), before mptcp_pm_userspace_created() runs, userspace
can announce the initial local IP with port 0 under a non-zero ID.
mptcp_pm_userspace_created() only checks for an existing ID 0 entry, so both
entries end up in userspace_pm_local_addr_list.

Removing ID 0 then unlinks that non-zero ID from anno_list, cancels its
ADD_ADDR retransmission timer, and decrements msk->pm.add_addr_signaled.
A later remove of that non-zero ID will silently omit RM_ADDR when no
matching subflow exists.

[Severity: Medium]
Can replacing the subflow->local_id =3D=3D 0 check with
mptcp_pm_has_subflow_saddr() silently omit RM_ADDR(0) for an active ID 0
subflow?

After removing ID 0, userspace can create a subflow with ID 0 and a wildcard
local address (0.0.0.0 or ::).  The wildcard address is stored in
userspace_pm_local_addr_list, while __mptcp_subflow_connect() sets local_id
to -1 and subflow_chk_local_id() later assigns local_id =3D 0 for the real =
IP.

On removal, mptcp_pm_has_subflow_saddr() compares the subflow's real IP
against the wildcard entry, returns false, and skips RM_ADDR(0), leaving the
peer unaware that ID 0 was removed.

Conversely, mptcp_pm_has_subflow_saddr() ignores TCP_CLOSE state and
subflow->local_id: if msk->first is closed with SOCK_BINDADDR_LOCK set,
inet_bhash2_reset_saddr() keeps its IP on msk->conn_list and triggers a
spurious RM_ADDR(0).

It also sends a spurious RM_ADDR(0) when only a non-ID0 subflow uses the
same IP on another port, since entry->addr.port is 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-mptcp-pm-u=
serspace-id0-case-v7-0-afe925038cce@kernel.org?part=3D6
