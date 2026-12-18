Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617777;
	b=b5IQsL5SgUT7WLV+aR6p4qKzl/x6ZGCpu2K21CQXmTUIyntIJi+Ns0D5iypdoFJLKdIO
	 j5x8PODt6W6KfqzJdPqtAXmDRjsQ80GrVaGLsi7W03f4U0O9nzb0f6r+9FaId8y08ANZp
	 rcxqiZDEVDJccjmdZx6LCkLKVg6mMjWYd3AKPSl0GL1s1D6fDFAjFRDAF1OOZEb2jTHWM
	 wQ9yAVbb+kglRjW/Em/mQkYp1GtVhm/+1YFqQTttUmaCLQGSckljod4zWYFlM8DmACux3
	 76MQnwBwC8FSC/v8+Be+BzCckCq9NhDz+aoBi4tb69WqMmthzP6qgCQuWsmP4kSK8pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617777;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h47+3WIqbCR6IUQEGRE37KXUMAo7gQ5rxXrwFqXfxCY=;
	b=bVQwsaJKbCHGT562HcpatAVxcPoA7X1CAD28rxkrXLCYr1+X2Wjpen09WkUba+lpVjm7
	 a8h/VHpv56WeXkrVAVdKqHbnBqIVarRSlCbIlEzga+5m9lTbOVyOhtX2y1sHfclmsjehv
	 5kuwefJDSHHjwa8/mHOxAMo9AuJSj23nKDrR5UN9GHi168uufesPXAeAWP24dzP6xz+Nk
	 6ZAV+1IMAGp0Pw/71x430r+lOuPnh7bFqLPs8qU1N/o9QF2T0YEYF0n58F8O/HXNbgwAm
	 9NxO4eOgBbkm4xwp+jvmw7Nbb0YC9riru2dKLGzeCNMRDhT1HuUAb+kdveJhZtQR34Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=We1AqsIB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F2B6606A32D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 18:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=We1AqsIB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 202821F000D9;
	Fri, 18 Dec 2026 18:16:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617777;
	bh=h47+3WIqbCR6IUQEGRE37KXUMAo7gQ5rxXrwFqXfxCY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=We1AqsIB5hAWSIc/A/LS5cj0lwDHDJW2BDa32SyDnbtRS/ZWI6Icn1P8+R5KJAaOZ
	 lPRJ84TP/oRKDJs9ZELcws8wwBpYMpLQwt10ofi8mU+luSosjv81YlhIoTHCpT+x1N
	 6z94nP68Sgd5m3oAZlscmoBzO7vakfcElVQWiaX1/3S+thP//D7HhV4HWyYWStyofm
	 /Nh8RhVE1AOhjRU8pVVFhaYJ5kilBt2exNWqHbXOEOYpQl3tzJIe626Ezi+sDVD3na
	 P1cI2jOtsubxDHoMPuFtSvAe193gGLBHkjMiszpLtmlGgLmzNj+OP7fmJUODYG61kq
	 9lunHdqgwHRuw==
Message-ID: <sashiko-outbox-278363@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v6 07/15] mptcp: pm: userspace: allow
 announcing ID0 addr
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-7-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
 <20261218-mptcp-pm-userspace-id0-case-v6-7-97023dab5c3e@kernel.org>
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
Date: Fri, 18 Dec 2026 18:16:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: subflow_create zeroes ID 0 port, breaking
  non-zero-port ID 0 entries
- [Low] mptcp: duplicate ID0 entry race in mptcp_pm_userspace_created()
--

commit af62cb6a9fd4d88f68af035bdf4a458502e2445e
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: allow announcing ID0 addr

This commit removes the check in mptcp_pm_nl_announce_doit() that rejected
MPTCP_PM_CMD_ANNOUNCE requests with address ID 0, allowing the userspace
path manager to announce ID 0 addresses.

Link: https://datatracker.ietf.org/doc/html/rfc8684#section-3.4.1-13 [1]

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 927b7605c81d0..fa9ceecd0b3af 100644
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
Can announcing an ID 0 entry with a non-zero port break subsequent
MPTCP_PM_CMD_SUBFLOW_CREATE calls for ID 0?

Once ID 0 is removed, dropping the id =3D=3D 0 check lets
mptcp_pm_nl_announce_doit() insert an ID 0 entry with a non-zero port into
userspace_pm_local_addr_list.  mptcp_pm_nl_subflow_create_doit() still
zeroes the port for ID 0 before looking it up:

net/mptcp/pm_userspace.c:mptcp_pm_nl_subflow_create_doit() {
    ...
	/* The ID0 entry has no port: this one is only for the new subflow */
	if (!entry.addr.id)
		entry.addr.port =3D 0;

	err =3D mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
    ...
}

Because mptcp_userspace_pm_append_new_local_addr() compares addresses with
use_port set to true, the stored non-zero port fails to match port 0 while
the ID matches, so subflow creation for ID 0 fails with -EINVAL regardless
of the port userspace passes.

[Severity: Low]
Can announcing ID 0 before MPTCP_EVENT_CREATED race with
mptcp_pm_userspace_created() and insert a duplicate ID 0 entry?

On active open, mptcp_connect() publishes the socket token before the
SYN-ACK triggers mptcp_pm_userspace_created(), which unconditionally
appends an ID 0 entry without checking if one already exists:

CPU0                              CPU1
mptcp_connect()
  mptcp_token_new_connect()
mptcp_pm_nl_announce_doit()
  ...append_new_local_addr()
    list_add_tail_rcu(id 0)
                                  subflow_finish_connect()
                                    ... -> mptcp_pm_userspace_created()
                                      list_add_tail_rcu(id 0)  <-- duplicate

Because mptcp_userspace_pm_lookup_addr_by_id() only returns the first
match, a single MPTCP_PM_CMD_REMOVE for ID 0 leaves the second entry
stranded in userspace_pm_local_addr_list, so reusing ID 0 with another IP
fails with -EINVAL.

Checking whether ID 0 is already present under msk->pm.lock in
mptcp_pm_userspace_created() would avoid the duplicate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-mptcp-pm-u=
serspace-id0-case-v6-0-97023dab5c3e@kernel.org?part=3D7
