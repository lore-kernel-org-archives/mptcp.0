Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944734;
	b=dw9Fna6nK5NURurpfFexGwseNjgsa1TmYcfHrCjBYnH5LDpFfI2c8ud1U7lTiPZFFnw7
	 v0yHgntH5SD5SRixZKV27oD7Pli8vEVZSFnOZtwkD6k6eSw+oYZ7+y699LALWPdO85ZHX
	 zHzXHHhl8x6E3VKq/YPJl/TZe27cErfmKsRJMZpBj+bkJF2UXZSmnmhSfV1teOeL9tnIe
	 nr7ri4jMfXyvjOZF8a4FZEPtnH86YOgN86ka4jxQubxNGSXnCBmSXiI9zXnxRjEsThtGR
	 0dtPW9nca7jCl7fpskbdMywYctvm7vVdevop9CuY8ML3+i+YZLfTEe1E2yzHygCMN7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944734;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pcHkAWYfTdda3zFStCPvlGv08P2LA0XkbEKbvcc7v4k=;
	b=zZyTXdwdM4uIsLIF0sXpckrUGgfKXUCZykpDQx3BWgbfP5Ku95CZ7xbEFuGpYHGqsv+j
	 OJykDcoUqiaHDI0F/5wYeJPY1yiFsB/R+FZuFBXu9c9SpJGAKV+0teD5/xbQKf00fdY7Q
	 kaRIqf58tXSavxSGSJpIZ+eqKmUPF8BxiWnCUsSuN0IypCEm9jw+bp0UJ0Rvg36itbm3d
	 6u/ZZslja5F6BTM0TtxNXgN2VPjxMwCm5RigNnefm3oRGGWgNUhea7hJiE4GESKmvkno3
	 SYgga76zWI/bKtwQAi45+lTit7468LmQrMz26Ab7C3CgG/qFD52LLpxYNVFomhTtCSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjuB9tdt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC74606A333
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 13:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjuB9tdt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77FEC1F000D9;
	Tue, 22 Dec 2026 13:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944734;
	bh=pcHkAWYfTdda3zFStCPvlGv08P2LA0XkbEKbvcc7v4k=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hjuB9tdtpkUS3IUwBYUEm02Mn4OePx07znIfdj01ejAa9wXtLyRHhJEVVFzvQ4hhz
	 AcYbxJ/Tf7kuYp+fpBdi02T9umMQLv9w+mxGqyw2WyPPaSWyLnL6xB9CPRDO1OCSUZ
	 En4O3KjVDEtywXArk8ipPvQInInTFIo4QW4yKZ32OWJsRvNYhWHimu/MrHUQRlkowz
	 xx96BSnb88pAEwMoiR6asItn1w0q5Yd/03zK7N58nc2ltOG2R8mTGej1VMuk5OR+w8
	 PhWMGLP29gs3FyuxYbtZQwmrR2vMKFmLprlWO19LCA5S43A+rYyaYLmoUIaC0dzys4
	 t5+J6VLZHxEuw==
Message-ID: <sashiko-outbox-284346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net 13/13] mptcp: pm: userspace: cap
 extra_subflows on Netlink subflow creation
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-13-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
 <20261222-mptcp-cmason-fixes-extract1-v1-13-1869f51c504b@kernel.org>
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
Date: Tue, 22 Dec 2026 13:05:34 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mptcp: pm: userspace: -ENOSPC path deletes active local
  address entry
- [Medium] mptcp: pm: userspace: U8_MAX cap still overflows u8
  mptcpi_subflows_total
- [Low] mptcp: local addr publication race in
  mptcp_pm_nl_subflow_create_doit()
--

commit 6f1a21aa76bc8d75a00b8832463974175050bc7d
Author: Quanye Yang <quanyeyang@proton.me>

mptcp: pm: userspace: cap extra_subflows on Netlink subflow creation

This commit caps msk->pm.extra_subflows at U8_MAX in
mptcp_pm_nl_subflow_create_doit(), returning -ENOSPC and deleting the
local address entry when the limit is reached.

Link: https://lore.kernel.org/all/20260902-mptcp-pm-extra-subflows-v1-1-685=
40a866e5a@proton.me/

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index f723a134356f3..9d179d0d2211f 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -427,6 +427,12 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *=
skb, struct genl_info *info)
>  	local.ifindex =3D entry.ifindex;
> =20
>  	spin_lock_bh(&msk->pm.lock);
> +	if (msk->pm.extra_subflows =3D=3D U8_MAX) {

[Severity: Medium]
Can capping extra_subflows at U8_MAX still overflow the __u8
mptcpi_subflows_total field reported to userspace?

When 255 extra subflows and the initial subflow are open,
mptcp_diag_fill_info() adds 1 to 255 without saturation:

net/mptcp/sockopt.c:mptcp_diag_fill_info() {
    ...
	info->mptcpi_subflows_total =3D info->mptcpi_extra_subflows +
		__mptcp_has_initial_subflow(msk);
    ...
}

This wraps mptcpi_subflows_total to 0 in MPTCP_INFO and sock_diag.
Capping extra_subflows at U8_MAX - 1 (consistently with the MP_JOIN
path) or saturating the addition in mptcp_diag_fill_info() would avoid
the wrap.

> +		spin_unlock_bh(&msk->pm.lock);
> +		GENL_SET_ERR_MSG(info, "too many extra subflows");
> +		err =3D -ENOSPC;
> +		goto delete_addr;
> +	}
>  	msk->pm.extra_subflows++;
>  	spin_unlock_bh(&msk->pm.lock);
> =20
> @@ -437,6 +443,7 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *s=
kb, struct genl_info *info)
>  	if (err) {
>  		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
> =20
> +delete_addr:
>  		spin_lock_bh(&msk->pm.lock);
>  		mptcp_userspace_pm_delete_local_addr(msk, &entry);
>  		spin_unlock_bh(&msk->pm.lock);

[Severity: Medium]
Does jumping to delete_addr on -ENOSPC unlink and free an active
pre-existing local address entry?

When the requested address and ID are already in
userspace_pm_local_addr_list, mptcp_userspace_pm_append_new_local_addr()
matches the existing entry without allocating one or incrementing
local_addr_used.

Routing the -ENOSPC error path through delete_addr then removes that
live entry and decrements local_addr_used, breaking later address
lookups and allowing the ID to be reused with another IP.  Checking and
incrementing extra_subflows before appending the address would avoid it.

[Severity: Low]
Can a concurrent incoming MP_JOIN SYN adopt a newly appended local
address before the -ENOSPC path deletes it?

CPU0                                       <softirq>
mptcp_pm_nl_subflow_create_doit()
  mptcp_userspace_pm_append_new_local_addr()
    list_add_rcu(&entry->list, ...)
    spin_unlock_bh(&msk->pm.lock)
                                           subflow_token_join_request()
                                             mptcp_pm_get_local_id()
                                             mptcp_pm_is_backup()
                                               <-- copies id and flags
  spin_lock_bh(&msk->pm.lock)
  extra_subflows =3D=3D U8_MAX
  spin_unlock_bh(&msk->pm.lock)
delete_addr:
  mptcp_userspace_pm_delete_local_addr()
    list_del_rcu(&entry->list)

If another subflow closes before the MP_JOIN final ACK arrives,
mptcp_finish_join() accepts the subflow with a local_id that is no
longer in userspace_pm_local_addr_list, so later MPTCP_PM_CMD_REMOVE
requests for that ID fail with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-mptcp-cmas=
on-fixes-extract1-v1-0-1869f51c504b@kernel.org?part=3D13
