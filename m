Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617980;
	b=L7Hsn84dv16Yk58xDmNAgvT9WcWgehgwHm6k1yVfgMu45fI/NUz/r2Ec/lixd8N3h53U
	 S8Aj/SihjKMceNnD+1MFb4nDtU/u2PSKnhJHQsstlQrpohaEZEAKaYD7e9ge++SjlQuGN
	 taCloce2dOQZ4HhUkI8DqRGobkLuonfqq+bagi4Ym8ewA4EzMnL/FlZm/3oJgGcgYCHf2
	 KUUPFbEszrCEUUzbCb79ML09xL1nHURc6K4hVLqqBatyEHEmaG9JlmYyZoH++on/wUnNn
	 il8YeskP76fGCG5YOOcqUOfEH6Bf854MPA8ubpEtT4nHxwomLQjTme3OfoLOaSlc/rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617980;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PZPSrGs80wPQ1mVUo9ZVGtVjOrDt7S8GEel+Tgd0vEM=;
	b=FTSmTB2QgOhFhnA2Djm1wPkwkM7cLrNF4qmKGIbwa+XC9St+BJtdAut2FgwjOi9T+PJJ
	 BTh8/8BlXS1oZ9gQbsCqi/dwNl1pY5znINJ2MkLX8DH/1syT6THrcYSUki53sWNQBnemO
	 JaQoSMbNRGhhFarw/sywWYwSFxZ6PNkoYu/EzgRPfgmjm0BErPsPds8pEjosLDyZpOj0Q
	 sBLdWG22PAK4ld374fdyptYFNQGdMxZ18bHncpj925TTCXT/DmiwmAKb6a3QVn9pUYRJe
	 0V5Sg9rTowD8v429kRHSg3cYHS8DxwuTox6DaiFMj8PtnvVzpHBlRbMe0Mqb0DHbYmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RP/bGI0f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A37606A32D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 18:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RP/bGI0f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C9951F000D9;
	Fri, 18 Dec 2026 18:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617979;
	bh=PZPSrGs80wPQ1mVUo9ZVGtVjOrDt7S8GEel+Tgd0vEM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RP/bGI0f3Jke8tdtunRfz/Sxf+Ar0Qf6sPgai+SFEAKnCBAc6os9obwGwTg8766iV
	 gKqtXhQ3GNDe81oi9mLgzFLwu9AqtElrdM45DuRJ3YTVWQY3gKw8pLL+tmO/dQ82wq
	 K8TkvAK5LUyK/I+SPFp7HplDYfZ5ybEicA3MAxfsItqL06+X9fR2to/NOV1Bg0JQqw
	 M58TUbbur95BcsAJerCCsfXjlfXypLgFdPNgHuCvyiw/z4RXgr8vjv8t/e5A2LFNiq
	 EYvaob1rID3G5EMubEipErJy7tFnNAgC9hS7C0uzhizABAK/isAZwFKOS66BJhg1sc
	 edGLrK7I5oTPw==
Message-ID: <sashiko-outbox-278374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v6 13/15] mptcp: pm: userspace:
 keep addr on subflow destroy
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-13-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
 <20261218-mptcp-pm-userspace-id0-case-v6-13-97023dab5c3e@kernel.org>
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
Date: Fri, 18 Dec 2026 18:19:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: pm: mptcp_userspace_pm_delete_local_addr() can delete
  new ID0 entry
--

commit fb4b9d1e080ab2633ad25e30397f316408cd2e76
Author: Geliang Tang <geliang@kernel.org>

mptcp: pm: userspace: keep addr on subflow destroy

This commit stops deleting the local address entry when a userspace PM
subflow is destroyed, leaving mptcp_userspace_pm_delete_local_addr() only
for rolling back newly added entries on subflow creation errors, and drops
its early return for the initial ID0 entry.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index a12ccdaee1cc2..c8cf1dc8a2332 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -135,16 +133,10 @@ static int mptcp_userspace_pm_delete_local_addr(str=
uct mptcp_sock *msk,
>  	if (!entry)
>  		return -EINVAL;
> =20
> -	/* Linked to the initial subflow: only removed with RM_ADDR */
> -	if (is_init_id0(entry))
> -		return 0;
> -
> -	/* TODO: a refcount is needed because the entry can
> -	 * be used multiple times (e.g. fullmesh mode).
> -	 */
>  	list_del_rcu(&entry->list);
> +	if (!is_init_id0(entry))
> +		msk->pm.local_addr_used--;
>  	sock_kfree_s(sk, entry, sizeof(*entry));
> -	msk->pm.local_addr_used--;
>  	return 0;
>  }

[Severity: Medium]
Can removing the is_init_id0() guard allow
mptcp_userspace_pm_delete_local_addr() to delete a newly reconnected
socket's initial ID0 entry?

mptcp_pm_nl_subflow_create_doit() appends the new entry before
lock_sock(sk) and rolls it back after release_sock(sk), while
mptcp_disconnect() and reconnect only take lock_sock(sk), not genl_lock().

Because mptcp_userspace_pm_lookup_addr() ignores addr->id and falls back to
a port-0 wildcard match, the rollback can match and free the new
connection's ID0 entry:

CPU0                               CPU1
mptcp_pm_nl_subflow_create_doit()
  ..._append_new_local_addr()
    /* adds E1 (IP A, P, id 1) */
  lock_sock(sk)
  __mptcp_subflow_connect() /* fail */
  release_sock(sk)
                                   mptcp_disconnect()
                                     lock_sock(sk)
                                     mptcp_destroy_common()
                                       /* frees E1 */
                                     mptcp_pm_data_reset()
                                     release_sock(sk)
                                   connect()
                                     ...
                                     mptcp_pm_userspace_created()
                                       /* adds E0 (IP A, 0, id 0) */
  spin_lock_bh(&msk->pm.lock)
  ..._delete_local_addr(msk, &entry)
    ..._lookup_addr()
      /* wildcard matches E0 */
    list_del_rcu(&entry->list)     <-- deletes E0
    sock_kfree_s(...)

Once E0 is deleted from userspace_pm_local_addr_list, subsequent
MPTCP_PM_CMD_REMOVE requests for ID0 fail with -EINVAL and ID0 tracking on
the socket is corrupted.  Keeping the rollback under lock_sock(sk) or
matching the exact entry/ID instead of a wildcard lookup would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-mptcp-pm-u=
serspace-id0-case-v6-0-97023dab5c3e@kernel.org?part=3D13
