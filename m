Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422125;
	b=f/7TIoiHi9Plzl7ubt4w6TehS6Ld+XoRHQURskY6ki6IEQYw2vC/QjaQL3STMD77sxKs
	 q/HYpE2qj4qDxjyGciXScTtVNjsyNTg5oLk0nWtd5rIcBVBItAM/3PMh6gnGnRcQ8KfIH
	 4dnFefvy1Cr0+9qZez/Zyy0mN33qL6uDieuVkVFQ3AHSRV57bGwBDi6qKX5dgJxkuNyCs
	 Gy8rxQ+aVTZlA7jGZhSw2VldjlCWKAA2/az+D/Oq1Pp2MxoGhkgDSq0b8vZdgD4Nbuo7u
	 S2Lp20yIJpZV0mon/I5n+ijkFUwl5CWZ7i6dqp5IlYARp7v4zAlMIksB5al5WLrUWEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422125;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pAxkSuY3aF5NA4RZ+A8BzR+dVex7mPlu1eaL10kATF8=;
	b=qKsh77HG71ET1ZlRx6F68gTkND0IsiTSOCP7kMU7q38IPRsFd+hd99qVtBAk+GV9btR/
	 27W4opjmr0y1WpzxkVLTE0jFEzci0Hm+iE1M79IGIgpd5Y45UV58E1AHSjz37LQ4/4DJF
	 LZLO/fsBz7oCDldPLwZHO9Q8zvCoMtfm6PNBB44OJ1J0LrtQog2Y2PgC602z+Lc95y+dC
	 rIhhxcyQdWZ9iiGZPBOOLuM+TopvBCDG8KEkd8lL+vFpd4IMMPd2roNJMPy5wGH5sBP1T
	 hEyqhvFkbmcs7Z3hmukprDA/SYyzC+rgQCUCBtcub2yKDB/YoJPWzLbxh1dv32dbE0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnDZlK2t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11936606A31D
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 11:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnDZlK2t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D14531F01566;
	Wed, 16 Dec 2026 11:55:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422124;
	bh=pAxkSuY3aF5NA4RZ+A8BzR+dVex7mPlu1eaL10kATF8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hnDZlK2tBlUTaUYppmpns9UgMqwn1CklGT9OoElrGa2rsA14i2FNx5Z8AeaEp5xU3
	 0d7s9aauecwPTP/skGq0L3mNl5DL2HY6czd+ABeUcMtz1rCSa/lJLG/0CtXrww8nug
	 RZCM2yxKP/IYF4mfPaB2bfvdUJ8Tu15YWwvAjU3ny0BrzTEOc7w3F0MmNrd9G7xLxo
	 dAVHDlsFM2ct2pEfGab7BVCWq5j/ki78xbgdjkVSels9VabXmDySYKd18v8kGKTOke
	 0T/1Kg4YHJtNWPQywxj21APnuk0nx4uStWn8rdH+/laWcqB36a96JWhl8KDCUzGmwL
	 g6uC28SogALDA==
Message-ID: <sashiko-outbox-272951@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v5 07/12] mptcp: pm: userspace: allow
 announcing ID0 addr
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-7-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
 <20261216-mptcp-pm-userspace-id0-case-v5-7-df1a58dd66f9@kernel.org>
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
Date: Wed, 16 Dec 2026 11:55:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mptcp: announcing initial ID 0 silently drops flags and
  ifindex
- [Medium] mptcp: mptcp_pm_get_local_id() collides on ID 0 after ID 0 IP
  replacement
- [Low] mptcp: duplicate ID 0 entry race between announce_doit and
  userspace_created
--

commit cb94b556982a21a652119f3d22c3977771afed2e
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: allow announcing ID0 addr

This commit removes the check rejecting addr.id =3D=3D 0 in
mptcp_pm_nl_announce_doit(), allowing the userspace path manager to
announce an address with ID 0.

Link: https://datatracker.ietf.org/doc/html/rfc8684#section-3.4.1-13 [1]

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index caaba143f8e40..1e20d3b1faab7 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -241,12 +241,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, s=
truct genl_info *info)
>  	if (err < 0)
>  		goto announce_err;
> =20
> -	if (addr_val.addr.id =3D=3D 0) {
> -		NL_SET_ERR_MSG_ATTR(info->extack, addr, "invalid addr id");
> -		err =3D -EINVAL;
> -		goto announce_err;
> -	}
> -
>  	if (!(addr_val.flags & MPTCP_PM_ADDR_FLAG_SIGNAL)) {
>  		NL_SET_ERR_MSG_ATTR(info->extack, addr, "invalid addr flags");
>  		err =3D -EINVAL;

[Severity: Medium]
Does announcing the initial ID 0 address silently drop its flags and
ifindex?

mptcp_pm_userspace_created() pre-populates the initial ID 0 entry in
userspace_pm_local_addr_list with flags =3D 0 and ifindex =3D 0.  When
MPTCP_PM_CMD_ANNOUNCE is called for that address without removing ID 0
first, mptcp_userspace_pm_append_new_local_addr() hits the existing
entry branch (addr_match && id_match) and returns 0 without updating
e->flags or e->ifindex.

As a result, MPTCP_PM_ADDR_FLAG_BACKUP is ignored by
mptcp_pm_userspace_get_priority() on incoming MP_JOIN requests, and
MPTCP_PM_CMD_GET_ADDR continues to report flags =3D 0 and ifindex =3D 0.

[Severity: Medium]
Can reassigning ID 0 to a different IP address cause two local IPs to
share Address ID 0?

After removing ID 0 (IP A) and announcing IP B under ID 0, an incoming
MP_JOIN on IP B resolves through mptcp_pm_userspace_get_local_id() to
local_id =3D 0.  However, mptcp_pm_get_local_id() unconditionally returns
0 for msk's original local IP before consulting the PM ops:

net/mptcp/pm.c:mptcp_pm_get_local_id() {
    ...
	mptcp_local_address((struct sock_common *)msk, &msk_local);
	mptcp_local_address((struct sock_common *)skc, &skc_local.addr);
	if (mptcp_addresses_equal(&msk_local, &skc_local.addr, false))
		return 0;
    ...
}

If an MP_JOIN later arrives on IP A (even after IP A is re-announced
under a non-zero ID), subflow_token_join_request() still assigns
local_id =3D 0, leaving both IP A and IP B mapped to Address ID 0 on the
same connection.

[Severity: Low]
Could mptcp_pm_nl_announce_doit() race with mptcp_pm_userspace_created()
and leave two ID 0 entries in userspace_pm_local_addr_list?

Once mptcp_token_new_connect() publishes the token (or
mptcp_token_accept() on the passive side), a daemon can announce ID 0
before MPTCP_EVENT_CREATED is emitted:

CPU0 (userspace PM)                 CPU1 (connect / softirq)
                                    mptcp_connect()
                                      mptcp_token_new_connect()
mptcp_pm_nl_announce_doit()
  ...append_new_local_addr(id=3D0)
    list_add_tail_rcu(id=3D0)
                                    <softirq>
                                    mptcp_finish_connect()
                                      mptcp_pm_userspace_created()
                                        list_add_tail_rcu(id=3D0)
                                          <-- duplicate ID 0 entry

Because mptcp_pm_userspace_created() unconditionally appends via
list_add_tail_rcu() without checking whether ID 0 is already present,
the list ends up with two ID 0 entries.  Lookups in
mptcp_userspace_pm_lookup_addr_by_id() then only return the first entry,
and a single MPTCP_PM_CMD_REMOVE leaves the second entry behind until
another removal or socket teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-mptcp-pm-u=
serspace-id0-case-v5-0-df1a58dd66f9@kernel.org?part=3D7
