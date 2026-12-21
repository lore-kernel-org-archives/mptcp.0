Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851994;
	b=iMnqZbdUpbEuRudcJ/7xvyd1K7XL5apqFbC7CfW/TDljFug8idpX7XSeXzaymDo8fvuV
	 tTp4ktrk30lqTYT7j5rVXIUyx8MhuEv5HO4fHQqkpFvplYUKFtkuRbzA++8NbjZ4Qo5w1
	 c8semw68gcvcjItUoFRgY5hXCb4cj3F02O/jyle3PBq9rfwfphvPrkBljOh+0BG6HhwWa
	 2VIh+5Pzsbf4HDpY/B7imW77S75x9BkRfl+eZL6iqzkHslhjY9i3Rm+sghG1zzKdyNAfL
	 eZVkuzcMqqT7iAsdmGIHS6sMm3D9N1srKkzPNXvoegd8+tcy4vWtOPdS91sZ59XqkRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851994;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2NaZrxgikKZ8mPqIz9g89oHTIx5TDEjITEltKPYlfAc=;
	b=ug5B9JmZsJsV3FHo72MUPL45n5XstO2IRSOLgCJI21wsVz/l5aTa+ee7BBu6UN5w80bY
	 MTsYfqU8XRUCd2NfkoaB06SbaCefSyQox+DrjROBdj+q0zu4OODIJfSM9vAL5P8hB+EAM
	 jVFuaopONBjE3TDCe9Nq75MybNwH28cHnELHEl0/NXmIrsmeYMNMslI0K/5KVwaEUc78x
	 RVh44WeXFAd1tQvpFxBT0mcUJ1pqQIr9oUUd156Z5312D1PSrJhUBfECzznKdAoUw8TmO
	 X6XNvMe3dLYF855ZYrgquk+gtbGM6Gnq6th04plzLQ42XNlEi0t3o/RSYzieuPK9f0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFo1kZ6r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE35606A336
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFo1kZ6r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C544F1F000DB;
	Mon, 21 Dec 2026 11:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851993;
	bh=2NaZrxgikKZ8mPqIz9g89oHTIx5TDEjITEltKPYlfAc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JFo1kZ6rXc47ElYjw1df3XZbgvaDfORw9kjjiLgFDgJSDW8VnDj/6UaovkRbfBauB
	 9tabDwyOGiJCd3gtnmWH8i7CqvEtV+fJFVox1/hH4g6Jskg/RYTlWOcfAibI6A3ALf
	 KAWnlfIgfZXLuXBcMOI1YAqXdMCYkq1griAXK+do/eMgtdtEt2UIMGIJ2qa97A1PBj
	 KOKNp47sGMnZbY8PcNa0EPRva92hdKFUG/lDrEvDOG6T+LCO1piVdD7WwoxdVrkAXn
	 jiWVhel2XKUPw3d/EMlC1B+1KaKOKFgxNMxrKDLtPu/WtiCqUTeVhSYXMGQuTdFnoZ
	 257Bb26CEnLMg==
Message-ID: <sashiko-outbox-281534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v7 02/15] mptcp: pm: userspace: properly
 handle the ID0 case
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-2-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
 <20261221-mptcp-pm-userspace-id0-case-v7-2-afe925038cce@kernel.org>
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
Date: Mon, 21 Dec 2026 11:19:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: mptcp_pm_userspace_created() can insert duplicate
  initial IP entry
- [Medium] mptcp: port 0 ID0 entry breaks msk_sport matching and allows
  shadowing
--

commit a9ec1680fb06209be49addf40f3afba436cd136c
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: properly handle the ID0 case

This commit inserts the initial local address (ID 0) into the userspace
PM local address list when a connection is created, instead of handling
ID 0 as a special case across every lookup.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index f335eef1d2c98..41e2be5468ab8 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -713,6 +727,33 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_=
pm_addr_entry *addr,
>  	return ret;
>  }
> =20
> +/* Add the initial local address (ID0) to the local list: easier that wa=
y */
> +void mptcp_pm_userspace_created(struct mptcp_sock *msk, const struct soc=
k *ssk)
> +{
> +	struct mptcp_pm_addr_entry *entry;
> +
> +	spin_lock_bh(&msk->pm.lock);
> +
> +	/* The userspace daemon might have already added an ID0 entry */
> +	if (mptcp_userspace_pm_lookup_addr_by_id(msk, 0))
> +		goto out;

[Severity: Medium]
Can this insert a duplicate entry for the initial local address when the
userspace daemon already registered it under a non-zero ID?

The socket token is already registered before mptcp_pm_userspace_created()
runs, so a daemon can call MPTCP_PM_CMD_ANNOUNCE for the initial IP with
port 0 and a non-zero ID first.  Because this only checks for ID 0, it
still appends {id=3D0, init_ip, port=3D0} behind that entry.

Once both entries exist, mptcp_userspace_pm_append_new_local_addr() hits
the non-zero ID entry first and rejects later ID 0 subflow creation with
-EINVAL, while mptcp_userspace_pm_lookup_addr() resolves the initial IP
to the non-zero ID instead of ID 0.

> +
> +	/* Fine not to handle the ID0 case in memory pressure */
> +	entry =3D sock_kmalloc((struct sock *)msk, sizeof(*entry), GFP_ATOMIC);
> +	if (!entry)
> +		goto out;
> +
> +	memset(entry, 0, sizeof(*entry));
> +	mptcp_local_address((struct sock_common *)ssk, &entry->addr);
> +	entry->addr.port =3D 0; /* msk port */

[Severity: Medium]
Does storing port 0 here break matching when userspace passes the initial
subflow's local port (msk_sport) in Netlink requests?

mptcp_pm_userspace_get_local_id() normalizes msk_sport to 0, whereas
mptcp_pm_nl_announce_doit() does not and mptcp_pm_nl_subflow_create_doit()
only zeroes it for ID 0.

Because mptcp_userspace_pm_append_new_local_addr() checks exact port
equality, a non-zero ID request for (init_ip, msk_sport) inserts a
duplicate entry alongside ID 0.

mptcp_userspace_pm_lookup_addr() prefers exact port matches over port 0
wildcards, so lookups for (init_ip, msk_sport) in
mptcp_userspace_pm_set_flags() then resolve to the non-zero ID.

Similarly, announcing (init_ip, msk_sport) with ID 0 after commit "mptcp:
pm: userspace: allow announcing ID0 addr" fails with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-mptcp-pm-u=
serspace-id0-case-v7-0-afe925038cce@kernel.org?part=3D2
