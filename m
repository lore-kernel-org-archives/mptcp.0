Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852588;
	b=vQInQr9IYxDUX7kxnH05U218OHV9E+U7LLLOh6n3Fukl7aKhbtRkB3IF88GYsLom+TQc
	 rvrPZRJ7fZgAMLeT1lV5veaV4lZKKu2VTzbnyNtb3F7iM6Mraem+TTIrkk3q6jxm4aO9Q
	 EFZ7Qw1uG68KZC1uVwgzAoMPp+qhRCY1iCsNL/m0KTlozStIyfhuUOG7gMz3ngCz2djGY
	 skHdO+wTM8hx5moT4kcdDY3H+tlXpKPF0g3aVmDhWXKxo+To9mYgVZMlNlL9hDxJVII5X
	 kboZRV4bm0QVgyLHaLzIBFHbS02EHcRHrKn/6ka1//+QT9h72QpEvF5ub3S6kvBmLlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852588;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yuc+N+BXPzFtCoiq0Itblu4BCtpwahAzmNZI1WPxaN4=;
	b=PQazqUXzC63GWEMEJnNRHePPTe34C7SPSendKAUAG3SuqRR31DrsR2EGCu/Hd60Zz7dF
	 J1hVqx9XZYAciUEgr58A1vjeneY6tSK60AGbDvYuBeROtdKXnJnBfzM6DDDmUnBKEZ+it
	 tUxdJZGK6R3vpbGebwe7L9in47Ev0E7Q5Y9wEV3g5tAZv9wMu1D72HkhSkXyaM+LoFzbZ
	 VacHA02Fr6gLtYkIpKSEfezfCFbFdHknjAtF/Lh1hTphFfdNqlgOM6q3Nnvg7rSE/RMlJ
	 KJmQ7ZWy+AM4TIPFfPSNSWja6Pf/LW0qtltD8dAa0ywWQTFnzA1cQ558EGSd1/VzFvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjJ4Svhe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E694606A338
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjJ4Svhe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 118141F000DA;
	Mon, 21 Dec 2026 11:29:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797852588;
	bh=yuc+N+BXPzFtCoiq0Itblu4BCtpwahAzmNZI1WPxaN4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BjJ4Svhep1iJXrKyrI4ZiFga+MgG8RBBhH0RXB12C19xiRjkaqP88tKTOcl5BVtK2
	 iHdqmyovP+GGZddvH7LC50ruSHhWxP0lXANkCzMSTeC0LTrm+PAd3K+gJbCUZveLye
	 ZLfZdtzE6Jh9RnQU4t4Li8c1sQL7R8MClTd15o2ktvLKo5a6rVFCloQ1Qp0/omWX04
	 664gqQ6jIvVW5BHzST414Ie7u0AE9OIm5trj83DNIzhcR1DZsAxQfE8HhmCNu7TQqm
	 I1VcBGEujue+uxU6f0LjCz2bhwCuIvryJUlt/+OrMP0g/rOmdYqZWxRjs63Q8ByT4k
	 AaHCNOg8uup1w==
Message-ID: <sashiko-outbox-281549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v7 13/15] mptcp: pm: userspace:
 keep addr on subflow destroy
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-13-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
 <20261221-mptcp-pm-userspace-id0-case-v7-13-afe925038cce@kernel.org>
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
Date: Mon, 21 Dec 2026 11:29:47 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mptcp: early ID0 subflow create error can delete initial ID0
  entry
- [Medium] mptcp: wildcard lookup in delete_local_addr() can delete new
  ID0 entry
- [Medium] mptcp: mptcp_userspace_pm_delete_local_addr() deletes ID0 on
  non-genl race
--

commit 5abdecf2da3dc948df810944693397f68b7ec7c7
Author: Geliang Tang <geliang@kernel.org>

mptcp: pm: userspace: keep addr on subflow destroy

This commit stops removing local address entries when destroying a subflow
in mptcp_pm_nl_subflow_destroy_doit(), leaving
mptcp_userspace_pm_delete_local_addr() only for connect-error cleanup and
dropping its early return for the initial ID0 entry.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 0abf85835771d..13296dd196aaf 100644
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

[Severity: Medium]
Can removing the is_init_id0() guard allow a failing early
MPTCP_PM_CMD_SUBFLOW_CREATE for ID 0 to permanently delete the socket's
initial ID0 entry?

mptcp_connect() publishes the socket via mptcp_token_new_connect() before
SYN+ACK triggers mptcp_finish_connect() -> mptcp_pm_userspace_created() in
softirq (without genl_lock() or lock_sock()).  If userspace sends
MPTCP_PM_CMD_SUBFLOW_CREATE with id =3D=3D 0 before mptcp_pm_userspace_crea=
ted()
runs, the following interleaving drops the only ID0 entry:

CPU0                              CPU1 (<softirq>)
mptcp_pm_nl_subflow_create_doit()
  entry.addr.port =3D 0  (id =3D=3D 0)
  append_new_local_addr(&is_new)
    /* inserts ID0, is_new =3D true */
                                  mptcp_finish_connect()
                                    mptcp_pm_userspace_created()
                                      lookup_addr_by_id(msk, 0)
                                      return  /* sees ID0, skips add */
  lock_sock(sk)
  __mptcp_subflow_connect() -> -ENOTCONN
  release_sock(sk)
  delete_local_addr(msk, &entry)
    list_del_rcu() + sock_kfree_s()  <-- initial ID0 entry lost

Because mptcp_pm_userspace_created() does not run again for this connection,
subsequent MPTCP_PM_CMD_REMOVE or MPTCP_PM_CMD_GET_ADDR calls for ID 0 fail
with -EINVAL, and ID 0 can later be bound to a different address.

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
Can mptcp_userspace_pm_lookup_addr() here match and delete a reconnected
socket's new initial ID0 entry via port-0 wildcard fallback?

mptcp_pm_nl_subflow_create_doit() appends the new entry before lock_sock(sk)
and rolls it back after release_sock(sk).  Because mptcp_disconnect() and
reconnect do not take genl_lock(), the socket can disconnect and reconnect
on the same local IP while the error path is unwinding:

CPU0 (subflow_create_doit)        CPU1 (socket owner / <softirq>)
append_new_local_addr(&is_new)
  /* inserts {id=3D1, ip=3DA, port=3DP} */
                                  mptcp_disconnect()
                                    mptcp_pm_destroy()
                                      free_local_addr_list()
                                    mptcp_pm_data_reset()
                                  connect() + SYN+ACK
                                    mptcp_pm_userspace_created()
                                      /* inserts {id=3D0, ip=3DA, port=3D0}=
 */
lock_sock(sk)
__mptcp_subflow_connect() -> err
release_sock(sk)
delete_local_addr(msk, &entry)
  lookup_addr(msk, &addr)         <-- wildcard matches ID0 entry
  list_del_rcu() + sock_kfree_s() <-- deletes new connection's ID0

Because mptcp_userspace_pm_lookup_addr() ignores addr->id and falls back to
matching any entry with port 0 when the original entry is gone, removing the
is_init_id0() check causes the rollback for id 1 to delete the new
connection's ID0 entry, breaking later MPTCP_PM_CMD_REMOVE(0) with -EINVAL.

[Severity: Medium]
Should mptcp_userspace_pm_delete_local_addr() match by exact ID instead of
using the wildcard mptcp_userspace_pm_lookup_addr(), and should
mptcp_pm_nl_subflow_create_doit() hold lock_sock(sk) across the append and
error-rollback sequence?

Although genl_lock() serializes concurrent Netlink PM commands, non-genl
paths such as mptcp_disconnect() and mptcp_pm_userspace_created() mutate
userspace_pm_local_addr_list without genl_lock().  Once the initial ID0
entry is mistakenly removed by a racing rollback, incoming MP_JOIN requests
to the initial IP get assigned a new non-zero ID and ID 0 can be reused for
another address.  Looking up with mptcp_userspace_pm_lookup_addr_by_id()
(or exact ID, address, and port match) and serializing the create/rollback
window under lock_sock(sk) would close these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-mptcp-pm-u=
serspace-id0-case-v7-0-afe925038cce@kernel.org?part=3D13
