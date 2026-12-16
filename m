Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439697;
	b=SbD7tmILiR3cQFJiudDvj3zqhc2pQ9Tqze+s74N8UstzP2FuVAOCcM2mLJ1nZzoRJIPS
	 ic8Y2nfX5I4S26R+LYuKsCQccQQPNIzRoWrOQV4vLjCRaMYYtOYA97+B+ED//AgdDXH6h
	 qx34G/nMOUrhVbvRgwhIVkdAjZU0M+rX/oMmFsC95SZQtgj6WoE7bwQdyv9KNyYkoZzm8
	 keMwAgXa7BfXTr5JuUFwd7QtFbMl1kc32v/mASeuq54/p0M8R3zjvKJ+VX377bKFyMe0f
	 D5v+vaDYT9FpZGORl0WIaGZ9ypq5FnHFhcUZ7EpE1T4LKvylz3hKwv3aQDMsFFHalWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439697;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e9Q9P1rLkQsHWoRaMC3zOO8ihreWTOfE3m1oZz7MRsA=;
	b=vWu4e0Fbf+UkIpYYz54p60pMc/bT03R5Dl2buQxjGUr6uHHCvqZvC/bRKCJgf1ROsXfP
	 jZptkywqWjSSeSD6reO4aLIflUsjmLZ+1I7I1OQi1uhWbOUtpKmQqa9NvAWb///A6lGbY
	 ypqLGfZyhZN9lmNnQBIAFG315ONApgYYt9VA7NWeYjoHkkwkBzzSiK+G0rMKe1J0MzTd3
	 Yua1yfzOwXIISHzB9KFAFYV9WGdDBK97eZNU/uczF0n4Ag5EnA57NuJo0JvcHeIEkgMtL
	 NCiYMdrOlxxXeogF4pjDoiWmsWmF9vtjfswcZk7fOlsak30Oc+ZUewUxwE/48xoveGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2jY+sap;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66502606A329
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 16:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2jY+sap
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FDCF1F0156B;
	Wed, 16 Dec 2026 16:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439697;
	bh=e9Q9P1rLkQsHWoRaMC3zOO8ihreWTOfE3m1oZz7MRsA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j2jY+sapubE2Gkg+GkuQxiafvQSItCRnrUBG7UL1Xxny/dRCm+9aTOqRJPXRyR9s6
	 TNxtfUWyDWW9wge/QXm/jF7lE109FMqlxsQ5ul4JvffRGFE7bCsKAxfjYEM6VGUSdH
	 tgfM237ZRH2OIxkQr62dKfB36dhHkAyZIXIWlLutvFS9abMOgtz19SNcGCNkIUZu5l
	 N8GmAK8rn/0+2otd4SXHhxa/ZPSHDM13NxRaPtLBB8EMmY8xTnCZm7QHy0e+0P3knk
	 4v4cSEA6gHA88qeAg1zRXYLg47YjbaQjbpjaVio4YXAX/Ioii5vZEPpklGZ74h0/MR
	 abe42H0JwdLEw==
Message-ID: <sashiko-outbox-273522@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 2/9] mptcp: process a DATA_FIN received with old
 data
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-2-39063154cdfb@kernel.org>
References: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
 <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-2-39063154cdfb@kernel.org>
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
Date: Wed, 16 Dec 2026 16:48:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: DATA_FIN scheduled before DSS mapping and csum checks
  in get_mapping_status()
- [Medium] mptcp: unconditional mptcp_schedule_work() on normal DATA_FIN
  in get_mapping_status()
--

commit 41da385b6b0967b882957107c46b8064c26dfac9
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: process a DATA_FIN received with old data

This commit schedules mptcp_worker() in get_mapping_status() whenever a
DATA_FIN is recorded with a data mapping or in the middle of an active
mapping, so mptcp_check_data_fin() still processes it if the mapped data
is old and discarded at the subflow level.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 856bebda076b7..712e23d2d7a52 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -1248,6 +1248,10 @@ static enum mapping_status get_mapping_status(stru=
ct sock *ssk,
>  			bool updated =3D mptcp_update_rcv_data_fin(msk, mpext->data_seq,
>  								 mpext->dsn64);
>  			pr_debug("DATA_FIN with no payload seq=3D%llu\n", mpext->data_seq);
> +			/* The current mapping, if any, can be old: not moved */
> +			if (updated)
> +				mptcp_schedule_work((struct sock *)msk);
> +
>  			if (subflow->map_valid) {
>  				/* A DATA_FIN might arrive in a DSS
>  				 * option before the previous mapping
> @@ -1258,9 +1262,6 @@ static enum mapping_status get_mapping_status(struc=
t sock *ssk,
>  				return MAPPING_OK;
>  			}
> =20
> -			if (updated)
> -				mptcp_schedule_work((struct sock *)msk);
> -
>  			return MAPPING_DATA_FIN;
>  		}
> =20
> @@ -1272,7 +1273,9 @@ static enum mapping_status get_mapping_status(struc=
t sock *ssk,
>  		if (!mpext->dsn64)
>  			data_fin_seq &=3D GENMASK_ULL(31, 0);
> =20
> -		mptcp_update_rcv_data_fin(msk, data_fin_seq, mpext->dsn64);
> +		/* The mapped data can be old, and then not moved to the msk */
> +		if (mptcp_update_rcv_data_fin(msk, data_fin_seq, mpext->dsn64))
> +			mptcp_schedule_work((struct sock *)msk);
>  		pr_debug("DATA_FIN with mapping seq=3D%llu dsn64=3D%d\n",
>  			 data_fin_seq, mpext->dsn64);
> =20

[Severity: Medium]
Can scheduling mptcp_worker() here process a DATA_FIN before the DSS mapping
and checksum are validated?

For data_len > 1, get_mapping_status() calls mptcp_schedule_work() before
skb_is_fully_mapped(), the map_csum_reqd !=3D csum_reqd check,
validate_mapping(), and validate_data_csum().

Because get_mapping_status() only holds the subflow lock, mptcp_worker() ->
mptcp_check_data_fin() can run while validate_data_csum() still returns
MAPPING_EMPTY for an incomplete segment, or ahead of fallback/MP_FAIL
handling on MAPPING_INVALID or MAPPING_BAD_CSUM.

If msk->ack_seq already matches data_fin_seq, mptcp_check_data_fin()
advances msk->ack_seq, sets RCV_SHUTDOWN, transitions the socket state, and
sends a DATA_ACK for an unvalidated or corrupted mapping.

Recording rcv_data_fin and scheduling mptcp_worker() only after mapping and
checksum validation succeed would avoid this.

[Severity: Medium]
Will calling mptcp_schedule_work() unconditionally here wake a kworker on
every normal MPTCP connection close?

Linux MPTCP senders piggyback DATA_FIN onto the final data mapping
(data_len > 1) in mptcp_write_data_fin(), whereas old data is only discarded
on the unlikely(before64(ack_seq, old_ack)) path in
subflow_check_data_avail().

Previously, an active reader holding lock_sock(sk) processed the DATA_FIN
inline in __mptcp_move_skbs() with no workqueue wakeup.  Unconditionally
scheduling msk->work here (and for data_len =3D=3D 1 with subflow->map_vali=
d)
adds a kworker wakeup and lock_sock(sk) contention on every normal close.

When userspace does not own the socket, the early worker can also acquire
lock_sock(sk) before mptcp_data_ready() runs, pushing the final segment onto
the backlog_list slow path.

Scheduling mptcp_worker() only when mptcp_pending_data_fin() is already
true, or after discarding old data in subflow_check_data_avail(), would
avoid regressing normal connection close.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-net-mptcp-=
misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org?part=3D2
