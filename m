Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422399;
	b=p2Muh0/f3tG8m2NVQIfZozXKF6GcuvkgXErkbDE5jN+/JH090fr5bTBq75OVeMXrItFp
	 IyCL2DvbJOxJ/AkmAOakOLu1ZtCInjeY+nZsXI52WaQqNpROncAaJ/bZfoxC93Xj8osnI
	 jd60OBhsSdOT9jlEvdylJg8bu7Zk5+i6J448V7q19FqYCV71ELuALyP3hLl+s5Cmt6LUe
	 oD4vweMIMYAe58Joa/N9DLV5veuqhYbFx8G0u5ilubRoUfWWty1fVSON0B20/rYO+pU91
	 LelQa4dHAJtp22z42dzsh6UEM4/RFxD/AEea2ecVl4xVVNDWCp9e4cyqzBIY3Yiq1kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422399;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=913j+yjYV0DAdMMyq+88XSYkA7YU8KzIQxcCdrW0DLM=;
	b=5D8GgnlOshay/3q2o+ANRIYCPpMcR4rNujGlgBw4iWTM8LA8YJKalLXKecBUBAX1MbYO
	 W9q8IEApOqzqqhgREBesLGFuNU1Y8W24kx0H2+kHvks+kkMBUhl80He/SHXWjqbsNV6Vn
	 2/8gPH7v5qvh+huna0qFR46uRtoIdo65HnEEhNWPHawC7dH/fETf3wrqaXtLQae1j/vIv
	 ybihcJd9jatcYG4ygemvHkZd/94RRJRwbYEMJcvUWAJrLAk+N8nSbHq+NMqDmJQMh9awE
	 RhBDTzP9wkmZxJC7w78c/g0Mc228g09y/0M//9+4BYW6PoURkWHZ7gYSqWN4/31zSig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHt7oEXZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA47C606A31D
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 11:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHt7oEXZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 542B61F00936;
	Wed, 16 Dec 2026 11:59:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422399;
	bh=913j+yjYV0DAdMMyq+88XSYkA7YU8KzIQxcCdrW0DLM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=HHt7oEXZSzicXt7FIIeNWL/X2CHaECsN5Hg8sEyMGELrhqC7NUY4v9Xd9x8rBghzy
	 p0N3cROsAIPo0RREBjMCTF0qb4DiR39KGOVZvEPWkNHIFCNAqM9Ksw/qieQV7avnNX
	 LoGmG3/Y+yBGQHHNswsQnE2zyotoj4wCF62W4dQ1nQWoufNA4NNPgixyJ/5k+9g4LD
	 NXq/r/N7xcE/cBy8z0cl2cEEULvyOk9CBFkXa0m3y5N28n/4AwRbpjdVd/esruXAYz
	 zYYN6SCc5T7TNkHLTtjP7oqYOclDfmGeVTF7APrmRx3iXasXTJzYd16np7JNwDcK1s
	 aWo4Qd8gX7uGg==
Message-ID: <sashiko-outbox-272961@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v5 10/12] mptcp: pm: userspace:
 drop delete_local_addr helper
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-10-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
 <20261216-mptcp-pm-userspace-id0-case-v5-10-df1a58dd66f9@kernel.org>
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
Date: Wed, 16 Dec 2026 11:59:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: missing local address rollback on failed subflow
  creation
--

commit 88c3fcfb9df1d1af8dd3538eb88e9546b77717a2
Author: Geliang Tang <geliang@kernel.org>

mptcp: pm: userspace: drop delete_local_addr helper

This commit drops mptcp_userspace_pm_delete_local_addr() and its calls in
mptcp_pm_nl_subflow_create_doit() and mptcp_pm_nl_subflow_destroy_doit(),
while decrementing msk->pm.local_addr_used in mptcp_pm_nl_remove_doit()
for non-ID0 entries.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 1e20d3b1faab7..134588b38481f 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -410,14 +384,9 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *=
skb, struct genl_info *info)
>  	err =3D __mptcp_subflow_connect(sk, &local, &addr_r);
>  	release_sock(sk);
> =20
> -	if (err) {
> +	if (err)
>  		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
> =20
> -		spin_lock_bh(&msk->pm.lock);
> -		mptcp_userspace_pm_delete_local_addr(msk, &entry);
> -		spin_unlock_bh(&msk->pm.lock);
> -	}
> -
>   create_err:
>  	sock_put(sk);
>  	return err;

[Severity: Medium]
Does dropping the error-path cleanup leave a newly appended entry on
msk->pm.userspace_pm_local_addr_list when __mptcp_subflow_connect() fails?

mptcp_userspace_pm_append_new_local_addr() inserts the entry, charges
sk_omem_alloc, and increments msk->pm.local_addr_used before connect runs.
If __mptcp_subflow_connect() fails (e.g. -EADDRNOTAVAIL), that entry stays
on the list, inflating local_addr_used and blocking ID reuse (-EINVAL).

Calling subflow create with ID 0 before full establishment (-ENOTCONN) also
leaves an ID 0 entry behind, so mptcp_pm_userspace_created() later appends
a duplicate ID 0 entry.

Could the error path roll back only when a new entry was inserted, or defer
insertion until __mptcp_subflow_connect() succeeds?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-mptcp-pm-u=
serspace-id0-case-v5-0-df1a58dd66f9@kernel.org?part=3D10
