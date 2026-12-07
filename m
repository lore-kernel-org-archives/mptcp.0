Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630596;
	b=Mkv205dc6QgOx54ycv6G9QZqkoilEjbNe+d5DdcZmExgkKQ18k+TE/sLD+wBHLdssmiU
	 J3y470ojwv1Lhu7cJWmqLbwn9YAg9kt3wIjA8z7xcXvXj6hdJaCEHClKmzsAInvijELf0
	 JFVTP69Pwd5gZo05psE+DgDfkU0NpzlGUKeWCTK51ohWT6qiew7+stQ+XOb/i6bOvuhjw
	 MaTp98jb/ouWSBLVudqql4hJrzN9hk8CX2NevGNyLQzKoat/33tEb1LPpxYHZl6FKniUi
	 KWy05FcdVHy3qSHO3l1fQiznBqadzWIYlzo3VjVLVURvuqP3+JhSGyXrHzPu04bVCrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630596;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=HwueN5LYmZUraI6ChdPPo8UCKC0k2M9FytOYMhsrViI=;
	b=aaaKaqQs49U8xufJ4fb8/1u5V3kHmvttgMUipRiJzoDJfnqB7nGRQBuaXea3I0+7TkdC
	 PlOsmJGnzp+jD1sonMYaarKz8MYCFn8iZC/+zOejDv3bZRERJPlmb3IwVWT9erAicvrWO
	 rV4nFtTLL9J+8sU8yaySi0dDlyA+T5BG/C/UoOJVCxnRtA7wXbYmEV5sswCjTynehdD9k
	 o2JrfFS8UNXtOgmlYN1lsS0nJY2WLmqkRdRTBPEfwEBHTzgytXVyQ66m5mwst52xR9MF3
	 PebHWkDMt3zZs73V6i36Jt3e2U+C6VZfOzP7uuK98d/0Mh1lxXD35XgOfXMdVGBeLpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ib/3tsxC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE79D606A31F
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 08:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ib/3tsxC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 472CC1F00936;
	Mon,  7 Dec 2026 08:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796630596;
	bh=HwueN5LYmZUraI6ChdPPo8UCKC0k2M9FytOYMhsrViI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ib/3tsxCu+S33EQ2TAyUF6LeGSBsKWVWxPVZNX4zIFYgV2t6/d1z0ShTaDQHpTTne
	 ApKCTWtX6/cbQmxiSjseIZKQqhUaFJb6GGqWSuF/9QP67YJykCXDgjnadqsrQQ8l1+
	 hXq8ZyjaxlQ0nIMAFx1wQVsAUkJ5KWHF4ffpzhr1dahAyl4XqkRcueFCJ0nph2TeYF
	 rWq8UGQORIxrJzXwvFNtDO7IOf4G+GSILwfCJd0NzGr1XOHlCFF7YPD1Y+vxh2zXiV
	 0tP4TUa43ZmJlvV9cqBWLMDUVkvweLOhh9MpOkqqX4l/aPKrcjDBmfERYSI0JgxPh7
	 6ZD3gsq/HJ3RA==
Message-ID: <sashiko-outbox-253531@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] mptcp: pm: keep port-specific endpoints from
 becoming ID 0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwon.cho@skku.edu>
Cc: mptcp@lists.linux.dev
In-Reply-To: <179654229702.483753.14916978481562491065@skku.edu>
References: <179654229702.483753.14916978481562491065@skku.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:03:15 +0000
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: pm: mptcp_endp_get_local_id() lacks port zero check
  for ID 0
--

commit 874702fe9f14dee160548b2ad10549c4fae48965
Author: Kyuwon Cho <kyuwon.cho@skku.edu>

mptcp: pm: keep port-specific endpoints from becoming ID 0

This commit zeroes the port during MPC endpoint lookups and restricts
rewriting an endpoint's ID to 0 in mptcp_pm_create_subflow_or_signal_addr()
to endpoints with port 0.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index f7396628490e3..0c16812c4d366 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c

[ ... ]

> @@ -368,7 +369,7 @@ static void mptcp_pm_create_subflow_or_signal_addr(st=
ruct mptcp_sock *msk)
> =20
>  		/* Special case for ID0: set the correct ID */
>  		endp_id =3D local.addr.id;
> -		if (endp_id =3D=3D msk->mpc_endpoint_id)
> +		if (endp_id =3D=3D msk->mpc_endpoint_id && local.addr.port =3D=3D 0)
>  			local.addr.id =3D 0;
> =20
>  		/* If the alloc fails, we are on memory pressure, not worth

[Severity: Medium]
Should mptcp_endp_get_local_id() also check !addr->port?

mptcp_endp_get_local_id() still returns 0 whenever msk->mpc_endpoint_id =3D=
=3D
addr->id.  If msk->mpc_endpoint_id is stale (for example after a flush) and
collides with a newly added port-bearing signal endpoint's ID, this path now
announces that endpoint with its non-zero ID.

When that endpoint is later deleted, mptcp_nl_remove_subflow_and_signal_add=
r()
calls mptcp_endp_get_local_id() and gets ID 0 instead, sending RM_ADDR for
ID 0 and tearing down ID 0 subflows rather than removing the announced
non-zero ID.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179654229702.483753=
.14916978481562491065@skku.edu?part=3D1
