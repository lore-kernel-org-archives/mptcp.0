Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953456;
	b=LjBwmu7GsVfd/XLZGue0mkQG/SOuRgJh9iPCZu+nJdvx5Nsv9n4Joj3X7O6nK8rZXYH2
	 lh14NWBNVER7JF7jiNxyeTAQ70g4xm/wO5XoWucOtbLvz5TWIQLGz4lypv6nTubyLE/qq
	 o9yr4jlx9GtB1ihUV+q/996pXQbKOhVCVFoPnT5fIKNXxIMPKUeLbhSPCIN+SG2+aVW/F
	 0f18vDv3gw33Hr/BCH9AYxzaKoaSpW5J3iJx8+5hsnFj9mkEBPpLktGo2qNng9+/WPINu
	 SI6awm29+D/xo0ae+6+LjA+JL1w0mrRyqce19jcHNXHzdBAUxTDT7eK5MbLYNf4X1YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953456;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LZaOIp8TIRT9PZE2IKISpMHOgo6hNkGLAHJdqHM8EfQ=;
	b=GaRQMJxy8w6zJ42sH57Cchkm85AIn48gK4jUaefe+v9hBUbJj+pxNAkat8q1eUIsQN9o
	 VoTHUCCdsiXlAmcKQ6FbeJ07eaAVxe+BPQ/IwTf3YYo0vbiWr5RgAaemSLcJodxwY/UXR
	 NpKP509BpPKNsYBNm/T030gW/cjCooQNK3IeZ2mfTmB4v38AwbrU5dC9FDxQdpwycuCmc
	 Pdf/a49gZZSt2zsmOOjJjaDccdLh56J5cYVYyvF/l1t/G3oVVTkti7+yX47TI8MMqq0SZ
	 4PE96oEquz+wrnKlOJdC/2HZ50nFbN3wH1OKwgEh8Qp17DzityTe+jR8RgCh9araY8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=caXTlEEY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C480606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=caXTlEEY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F22C1F000D9;
	Tue, 22 Dec 2026 15:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797953456;
	bh=LZaOIp8TIRT9PZE2IKISpMHOgo6hNkGLAHJdqHM8EfQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=caXTlEEY2lL+YXtqOE48r/XHLVI9lCU2GW+Hoz1MTpGjS8F9a1XrO4D740Wxh/Vs1
	 Ia0QsqZVQ02Yv/zaw3REYaOYWmgDNql6W7USR//6S2dyTV/qtBUc2wsyQaTIYAamWp
	 HqR4EKlYFRkNv+FQuG8ZYNLJQQgQB25ngNTLRVycAAMYJD4gJkIj1uglJA9mts90d7
	 PpkbQNf/GCqOa9FBb9U8ObCoxEezNB/miOiUlaUq7kDylfMLDx8zLi3fnZoLyW6mJx
	 vBHvarG3LuGKp3kpaDCJoXW/JpRalCEScv70RFTa9UtRp5Q97ZwuwbuTAhSulgr7sN
	 t8yIiWJlbN+Sw==
Message-ID: <sashiko-outbox-284532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v8 02/16] mptcp: pm: userspace: properly
 handle the ID0 case
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-2-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
 <20261222-mptcp-pm-userspace-id0-case-v8-2-4fe2ae8655ec@kernel.org>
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
Date: Tue, 22 Dec 2026 15:30:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: mptcp_pm_userspace_created() can insert duplicate
  initial IP entry
--

commit 2f8a341feaea77b04f605d035590a4f4a1b72fcd
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: properly handle the ID0 case

This commit inserts the initial local address (ID 0, port 0) into the
userspace PM local address list when a connection is created, and adjusts
address matching, subflow creation, and local address deletion to handle
that entry.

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
> +
> +	/* Fine not to handle the ID0 case in memory pressure */
> +	entry =3D sock_kmalloc((struct sock *)msk, sizeof(*entry), GFP_ATOMIC);
> +	if (!entry)
> +		goto out;
> +
> +	memset(entry, 0, sizeof(*entry));
> +	mptcp_local_address((struct sock_common *)ssk, &entry->addr);
> +	entry->addr.port =3D 0; /* msk port */
> +
> +	/* The initial address ID doesn't increment local_addr_used */
> +	list_add_tail_rcu(&entry->list, &msk->pm.userspace_pm_local_addr_list);
> +
> +out:
> +	spin_unlock_bh(&msk->pm.lock);
> +}

[Severity: Medium]
Can mptcp_pm_userspace_created() append a duplicate entry for the initial
local address when userspace already added it under a non-zero ID?

The socket token is published in mptcp_connect() before
mptcp_pm_new_connection() runs, so mptcp_pm_nl_announce_doit() can insert
{id=3DN, init_ip, port=3D0} in that window.  Because only ID 0 is checked h=
ere,
{id=3D0, init_ip, port=3D0} is still appended behind it.

Once both entries exist, mptcp_userspace_pm_append_new_local_addr() stops at
the earlier ID N entry (addr_match=3Dtrue, id_match=3Dfalse), so later ID 0
subflow create or announce requests fail with -EINVAL.  Checking for an
existing matching address as well before inserting would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-mptcp-pm-u=
serspace-id0-case-v8-0-4fe2ae8655ec@kernel.org?part=3D2
