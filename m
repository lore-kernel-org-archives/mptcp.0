Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421891;
	b=Sv4VPcEaxOFEbFU7W0WM4vt6dnNuDz8TjFZdo72T0l2c7xHiUt/kpeYfOuJxabwU1WXL
	 PIVZNyrrVt1JWZOgRJLz4WYSWYAt7hV3AB/k7U0NaBmgHrpEKaebzJnYftcKWYbJC2fan
	 muC/zdAw6DaAgRnjGGsT6oVv6BNkwrTZwajNr1ufrHN7DuaGjelhDecIwTFQjjrP16odm
	 p3R3GWQlEVTrBaqvZ3Q1C+pn1pY9eQ0gaHieRgJQNjT6t4yBUq5qvTEmFeaVdjfJgdp9C
	 lzOZ7QkwvYuXoPU5JHBbAqxy+sPhXnuZeg79d9obHC3/0m/rMyq5SehLkub7PtjNyig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421891;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KWVncgLrUIE0qT7NduJ15yGwm8YZrBBC3Xyrc1a1Ojo=;
	b=dpGf0YkDbODjibCjvry/2LU8xy9d7hxt1kNSxlJnKf0hpxaY1mtkcElKM6JI0WxjZFEF
	 syGOlc+VtY3XtSJHQA/c4UX01Rj19wSXym8ZJTlr9SFYfC0a+/SGSbK9YKRBRsLcZwoFr
	 WtC/zoLcXsZcPY/s2aXjVKQPB6k2MKLuc1iok9KHmvsIhQkPM+Rc5VFee8VTXgngIE6v9
	 NqUCHrDVCgp0kQFQa8rvGqDJG0EFfnAxdH0qZhWMiDGerVkoVhZH7gI9RLAb6evublAw6
	 GkgHG0wA2640KHeH6cMPtt0CNR6Kjdxvj5fbxJxYKlMmXUYSgXAWtAQ6wT7cM2mAMww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgsJsmSS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9271E606A31D
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 11:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgsJsmSS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D8351F00936;
	Wed, 16 Dec 2026 11:51:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421891;
	bh=KWVncgLrUIE0qT7NduJ15yGwm8YZrBBC3Xyrc1a1Ojo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EgsJsmSSqZzhAcfCAoflWWa2EqJE0C19NsviLGbxGjbxkm++krCogucbC56x08ghX
	 XNpRx+xfxHxFepzrb5YLwgJsKX323WEo3l28Le6Bi6KIE4R6ai0ikx/ZNo30wm7Xhb
	 ygxvzGqT923lwgqomEJejjh2kPJMKAHcKIK251K5rVUDT/syudO7ZbXAOfE+D39Ffx
	 GSDVS1DJBgsbW/M5aLLeO2jROpLju/qhZwhcDkmYrTVZzR5rRS6VcGN88S6E9MspXf
	 w1WiolIMsQU5uFdgx6nkLs0k7xUgIl7VFI5TAUvfPScUlOzoq1gE9+UFmOK3pjWjja
	 TBx3GYS0uZVFg==
Message-ID: <sashiko-outbox-272946@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v5 05/12] mptcp: pm: userspace: ID0 is not
 part of local_addr_used
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-5-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
 <20261216-mptcp-pm-userspace-id0-case-v5-5-df1a58dd66f9@kernel.org>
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
Date: Wed, 16 Dec 2026 11:51:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: mptcp_pm_userspace_created() can insert duplicate ID0
  address entry
--

commit eb956288c7da713d2a522f85e658ed2d5d74e764
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: ID0 is not part of local_addr_used

This commit skips incrementing msk->pm.local_addr_used in
mptcp_userspace_pm_append_new_local_addr() when appending an initial ID0
entry, matching the in-kernel PM.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 109e3df2eca3f..4811de67b3b13 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -105,7 +105,9 @@ static int mptcp_userspace_pm_append_new_local_addr(s=
truct mptcp_sock *msk,
> =20
>  		e->addr.id =3D id;
>  		list_add_tail_rcu(&e->list, &msk->pm.userspace_pm_local_addr_list);
> -		msk->pm.local_addr_used++;
> +		/* ID0 is not counted, like with the in-kernel PM */
> +		if (!is_init_id0(e))
> +			msk->pm.local_addr_used++;
>  		ret =3D e->addr.id;
>  	} else if (addr_match && id_match) {
>  		ret =3D entry->addr.id;

[Severity: Medium]
Can mptcp_pm_userspace_created() insert a duplicate ID0 entry into
msk->pm.userspace_pm_local_addr_list?

In mptcp_connect(), mptcp_token_new_connect() publishes msk->token while
the socket is still in TCP_SYN_SENT, before SYN-ACK triggers
mptcp_pm_userspace_created().

If userspace sends MPTCP_PM_CMD_SUBFLOW_CREATE with id =3D=3D 0 and port =
=3D=3D 0
in that window, mptcp_pm_nl_subflow_create_doit() appends the entry before
__mptcp_subflow_connect() fails with -ENOTCONN.  Rollback via
mptcp_userspace_pm_delete_local_addr() then skips it due to is_init_id0().

When the SYN-ACK arrives, mptcp_pm_userspace_created() appends another ID0
entry without checking whether one is already present:

net/mptcp/pm_userspace.c:mptcp_pm_userspace_created() {
    ...
	spin_lock_bh(&msk->pm.lock);
	list_add_tail_rcu(&entry->list, &msk->pm.userspace_pm_local_addr_list);
	/* The initial address ID doesn't increment local_addr_used */
	spin_unlock_bh(&msk->pm.lock);
}

The earlier ID0 entry at the front of the list then shadows the real
initial ID0 entry in mptcp_userspace_pm_lookup_addr_by_id() and leaves a
lingering ID0 entry after MPTCP_PM_CMD_REMOVE.

Checking for an existing ID0 entry under msk->pm.lock in
mptcp_pm_userspace_created() (or reusing
mptcp_userspace_pm_append_new_local_addr()) would prevent the duplicate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-mptcp-pm-u=
serspace-id0-case-v5-0-df1a58dd66f9@kernel.org?part=3D5
