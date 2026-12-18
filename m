Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617575;
	b=cDjI0+F6eRXcDCjynWZwS0unWIOyg2uZ+xcAIonxcuRw1W4NBscP1oPb8zd/AIZeeH1R
	 DUb6Xk9WQ1STJIplKtR77sKOcn1vMPAI52z6fwyaJsfz2qUen13DEvX6EwqxYnKeCde0E
	 f/hylDoKR6f17dGJzezyDrooXKlQhesUUCd/kc8Ie6hN+29Crjx0xSg6BklVeXZ5STJSO
	 8HXXwMNt9pqwE+zLVBRtIfDPQWCJ5bza62GLuW6LBrr7KyZtVD4an+4b6enVp5s0+9pZm
	 C8boCMHMYAlBh3evwIuC4l11RnuGTzUCU3nfuk2GwxwcDLJaQaWaFhPKNd/RDrcuuow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617575;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GXuwSffVOHiZKWObT3jhpicf8sgkx8xIgs0MPo26imQ=;
	b=3YtATz2Tm/6SARKKFlE5jpaNQc1txsA6OQLsotwqAjKHs0wphissySRG9xU+RpZwoFmP
	 2OO0T53vVUJpKgK0/Mqva1PRdW1eCjNl/Axy0o22zAFk/t0OLL+PDPJ8TjcbGP5yfMHpT
	 cJAZoib4nm61W88Bhzm6Uax0TYTqBBFqsmEDJ8sZHryr6+dqqKJDch4ptFeUEY1ztmhQv
	 P4Kde4V0dNtQthwc+YhyhZ2LNOGUHQnGUjjxTYQ1WYVRVCd9SfQLSHdU+onaMDlYa4/Au
	 ydoUQ4QxmurMa6D2JYMrWCvUTW20FOZmqi/wkxZIhZR/fDlKrfjNT/JOM2eRhdqu4tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KClhlwCg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4299E606A32E
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 18:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KClhlwCg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9D0A1F000D9;
	Fri, 18 Dec 2026 18:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617574;
	bh=GXuwSffVOHiZKWObT3jhpicf8sgkx8xIgs0MPo26imQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KClhlwCgzKEpX39P9XsMRHLRmAL5gxX3u/v7KDkv100IlyXFUpPugT5TEUY7a90EH
	 oekjyRcP14D4AseQULTNN0eFFW1oCKP5vStrCS+Q0bk3q8zm96SPtGUrqM3klwcE1B
	 vOY8y4dSGYHR63l7qTvQSzuZd/0noHmrqV3RvsULQS5By84tEuFqFdoaFswX427wj9
	 NJSES13XIqUk75ayxi9iw7UA2hmlEo1tMlRWP1+KROeu4Po2iamILcZPKIodjjdkxt
	 sToNMsdhEtAtL5MuyGgMFBDu5lNcoDYlqUgStmwV6UWRf4lL3n2LAa6Zu+7hgl6Xxg
	 lruozCyr/ZvCA==
Message-ID: <sashiko-outbox-278356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v6 02/15] mptcp: pm: userspace: properly
 handle the ID0 case
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-2-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
 <20261218-mptcp-pm-userspace-id0-case-v6-2-97023dab5c3e@kernel.org>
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
Date: Fri, 18 Dec 2026 18:12:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: port 0 ID0 entry breaks msk_sport matching and allows
  shadowing
--

commit 49c21d471e18f0482f0fd3f727fe4ad1f90eb2ed
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: properly handle the ID0 case

This commit inserts the initial subflow local address (ID0) with port 0
into msk->pm.userspace_pm_local_addr_list on connection creation so ID0
can be handled like any other local address entry.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index f335eef1d2c98..a3711f3a71432 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -713,6 +727,26 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_=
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
> +	entry =3D sock_kmalloc((struct sock *)msk, sizeof(*entry), GFP_ATOMIC);
> +	/* Fine not to handle the ID0 case in memory pressure */
> +	if (!entry)
> +		return;
> +
> +	memset(entry, 0, sizeof(*entry));
> +	mptcp_local_address((struct sock_common *)ssk, &entry->addr);
> +	entry->addr.port =3D 0; /* msk port */

[Severity: Medium]
Does encoding the initial subflow port as 0 break matching when userspace
supplies the initial port (msk_sport)?

mptcp_pm_userspace_get_local_id() normalizes port =3D=3D msk_sport to 0 bef=
ore
calling mptcp_userspace_pm_append_new_local_addr().  However,
mptcp_pm_nl_announce_doit() does not normalize the port, and
mptcp_pm_nl_subflow_create_doit() only clears it when entry.addr.id is 0.

Because mptcp_userspace_pm_append_new_local_addr() checks strict port
equality, announcing or creating a subflow for the initial IP with
port =3D=3D msk_sport and a non-zero ID inserts a second entry alongside ID=
0.

Since mptcp_userspace_pm_lookup_addr() prefers exact port matches over
port 0 wildcards, subsequent lookups for that address and port return the
non-zero ID entry instead of ID0.

Once commit "mptcp: pm: userspace: allow announcing ID0 addr" allows ID0 in
mptcp_pm_nl_announce_doit(), announcing the initial IP with port =3D=3D msk=
_sport
and ID 0 also fails with -EINVAL because id_match is true while addr_match
is false.

Normalizing port =3D=3D msk_sport to 0 before matching in
mptcp_userspace_pm_append_new_local_addr() would keep the port-0 convention
consistent across all callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-mptcp-pm-u=
serspace-id0-case-v6-0-97023dab5c3e@kernel.org?part=3D2
