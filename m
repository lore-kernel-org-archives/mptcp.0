Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831400;
	b=36sZS8AFzj0XHGy1ODkbUovz3AbVd5MFtB+a8bJYwz/Z48BpCceqcTGxYKKK3O3fLcRi
	 Q4nVjDvV9wsPu07+dtlVc5zrFx/ig6CL4pc594HXJGi659Ri47F8EXWexC7znN7KxEY0g
	 sghYisokWdeltQ1IDUDDNLgU1TZsqMghLkwXm3aImLoWZGsRInZRlYG87u0WfOc7YkW7r
	 JYae5T53jkIR+4ylMjnjcZEa8hSmlx+QFSvYHdnjlOUT3T96/TKKVOiPDpkb894Ghgy7G
	 Qk9cyIyfq0fk7AXz8fU+28fav4bRFSZR0PDpWTBiF+mQ65ufR9lrsv1byAVD4az1u1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831400;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yCWTsxiE8QwpPQH/7mxLk7N2FvkYzEVRUcXsD62EBbI=;
	b=E5rmxMqHmDPcokyMbrIA6k5WWOFpr9rcn9cB8W6J9QhCHh9zOTrKHhH313z8MW4wsDh4
	 MUw8SzUN4bt5gqBaD+uOq5Hc15SbQCK62L4pjZEJaEE7bawRHcYeqSw5qsIwg+Qp8DoVX
	 48fYlhF+jaBkFR6VO2VjPInuuyJ34PRrpw8TYMgFrVtq+ELvOWWWZyw0WMrVd3Z+j7kiQ
	 zyF7i5RljiXOD/q7RGFUzM2O9BBs4F40/RGNnv4xMSARy8C9Lz894dzdq27Iz7jn8OBCB
	 IDtdfzM1t+/s4wrv0RqHAv3L/QPZbxO4mqwCvdkidLlyluGAmq6ZBjPFi6l6luP6EZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItViho0D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE410606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 05:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItViho0D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83EEA1F000D9;
	Mon, 21 Dec 2026 05:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831399;
	bh=yCWTsxiE8QwpPQH/7mxLk7N2FvkYzEVRUcXsD62EBbI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ItViho0DesaoGScVC52+5NfsbehTRq+gOXIoG66NEgBenpYqW2LsVK6tr0HZhUt6w
	 CfVK92trk8W4xgV8iU+esfG2suHxGDCYc/EiIkUlUY4vtNBsOjZEfmeU5ArvJ36JNF
	 NLWD297Z4q9GMVbKmkJSio3BXZRe46hIMRzAy9JE+HssCkOW1qmi8rRxewq3764eDQ
	 MQxcnyBde580DrWjxKRF52R9NOrLbx6aJLFWJVA7sa+cnJbUQHemysgxBE8DKuHHjt
	 uCvRBH0WZGdiQGZEfQjcGv3OPcdY/BfMlQBl/MaHfC4MZyYRqoGNWKkEB8wkBkZb6I
	 uIvv9DdRNozBg==
Message-ID: <sashiko-outbox-280979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mptcp: use refcount_inc_not_zero_acquire() in token
 lookups
Reply-To: sashiko-reviews@lists.linux.dev
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: mptcp@lists.linux.dev
In-Reply-To: <179782946960.3834726.12831301698194498475@otcaix.iscas.ac.cn>
References: <179782946960.3834726.12831301698194498475@otcaix.iscas.ac.cn>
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
Date: Mon, 21 Dec 2026 05:36:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mptcp: missing Fixes trailers for refcount_inc_not_zero() in
  token lookups
- [Low] mptcp: stale line numbers in commit message contradict
  net/mptcp/token.c diff
--

commit d844d92f6b95fb1bf3fae1ab3ce18a0eb257f595
Author: wangyang <wangyang25@otcaix.iscas.ac.cn>

> mptcp: use refcount_inc_not_zero_acquire() in token lookups
>
> Replace `refcount_inc_not_zero(&sk->sk_refcnt)` with `refcount_inc_not_ze=
ro_acquire(&sk->sk_refcnt)` in `mptcp_token_get_sock()` and `mptcp_token_it=
er_next()` (`net/mptcp/token.c`).
>
> Affected Location:
> - Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
> - File: `net/mptcp/token.c:263`
>
> ```c
>         sk_nulls_for_each_rcu(sk, pos, &bucket->msk_chain) {
>                 msk =3D mptcp_sk(sk);
>                 if (READ_ONCE(msk->token) !=3D token ||
>                     !net_eq(sock_net(sk), net))
>                         continue;
>
>                 if (!refcount_inc_not_zero(&sk->sk_refcnt))
>                         goto not_found;
>
>                 if (READ_ONCE(msk->token) !=3D token ||
>                     !net_eq(sock_net(sk), net)) {
>                         sock_put(sk);
>                         goto again;
> ```
>
> Analysis:
> `SLAB_TYPESAFE_BY_RCU` acquire-ordering defect in `net/mptcp/token.c:263,=
324`.

[Severity: Low]
Are the file line references in Affected Location and Analysis stale?
They do not point to the refcount_inc_not_zero() calls in
mptcp_token_get_sock() and mptcp_token_iter_next() modified by this
diff, so they should be updated or dropped along with the external
repository tag.

>
> Verification:
> `herd7 7.58` AArch64 litmus verification: relaxed RMW pin (`LDXR`/`STXR`)=
 allows reading a stale identity field before secondary revalidation (`Some=
times 1 7`), whereas acquire-ordered RMW (`LDAXR`/`STXR`, matching `refcoun=
t_inc_not_zero_acquire`) yields `Never 0 6`.
>
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
This fixes a memory-ordering bug in lockless token lookups.  Should this
include:

  Fixes: 2c5ebd001d4f ("mptcp: refactor token container")
  Fixes: 96d890daad05 ("mptcp: add msk interations helper")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179782946960.383472=
6.12831301698194498475@otcaix.iscas.ac.cn?part=3D1
