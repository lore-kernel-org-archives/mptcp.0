Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633677;
	b=U8n2D2S14xtY/+ry/+cGr++/yBX8s+fZtgxzVKuRQGncR8mQn/nfG9yPcX0IkCVbjGCl
	 cIrXTYUq2WbFjQwAlSyF2Ev2IGQHwjtX/FwQ4HQcgeEA/AFgv1MAwrpdG5djNJt2FsCVi
	 2TSyKC2aYmaoLapfj81Yi+qMy5c7TeF2AzWAwB/SeG8Bxa7rAXNiWq8+0zDBZEpYFLbLT
	 ES7HBVUuqYXhnucfJmYS4zTviu/mhERS0ARoqaJup39MuUABXvX2ErV9L7sx/u3PM+hZW
	 E0A8JDPDsN6S7hLqY08zJV53oui+DMZvV7Q8RTMrUrkuGmd/5E8rt6Ij6k5Vy5dM0wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633677;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=K3vyJBHIC/7fI0gggGpzw+vzwHD6MGqeGUHOOeGbNiU=;
	b=fISx4Rr14aIg/GMG0fzu9xdnqJxercJuwBbnRVJBDw0IlDd1bLaiCAOP7Oso7UzPGbIV
	 3Me/ze13Ap/nhRJXO4HTGb6SeW44ttHQEp7rvM0uMKFkKleKVMTfyR5oBIfN9VdI/CAxK
	 A1xxjg8gs0rw5XyoEO3gP5TDe9OedhJJNAwFjetgtPupqoc25/pVubLCYVv+5VSrH5fCZ
	 FVFTS+NyVFmu2fS3OPFb1Eomrxb+/8q5FkXuVj58SLOqZM3QtXqPJ8nu8mlzunwYtm0WF
	 2+OLHVDcUCDWg/+EqYkmH1eygETjr+rqwaL+NasiaiLwf4GkqaFY3AEwwsW70BKaTtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JckQCFHD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC98606A31D
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 08:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JckQCFHD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8F71F00A11;
	Mon,  7 Dec 2026 08:54:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633677;
	bh=K3vyJBHIC/7fI0gggGpzw+vzwHD6MGqeGUHOOeGbNiU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JckQCFHDx8mjEuVuD4FOg1Z1Qb2x6kjc0e2VDw+pm4L3A4iBTS5YHxTMqkaloG5nZ
	 spIivq9EM+PIFfevcwWktdia9+twnBK2qE+gtnk7a2C9PTmCxXzXsrBTgjEFWd9kfq
	 rHfVKUMPDTOyBs5HC6XpozedYZuCKj41IpnchFAo2pWj7yrxglhYHQTbeiCxGaxgfJ
	 97wHCtKWAMP/4Kt8RdTdUmVbPQo/Hu7E+0Kn/KezuRkcOk/f1VPEIQK6fRERH2XsAV
	 2mMZ1OqO01ZAkylm2Ur73Y0AsN+s/SvXa8CYwWxMDsgz/7bvaoIJfBCCnORAYOWfC7
	 JtwTS7oK9ZLaw==
Message-ID: <sashiko-outbox-253632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v31 5/6] mptcp: remove CB offset field
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <810ef999db31a8d6bc817b120268f3ad964cbc79.1796629227.git.geliang@kernel.org>
References: <cover.1796629227.git.geliang@kernel.org>
 <810ef999db31a8d6bc817b120268f3ad964cbc79.1796629227.git.geliang@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:54:36 +0000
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
- [Low] mptcp: inaccurate and incomplete commit message for CB offset
  removal
--

commit cb853c3d43a117519b2ca1556432d9c3770823f7
Author: Paolo Abeni <pabeni@redhat.com>

> mptcp: remove CB offset field
>
> Instead, use a new msk-level field to track the bytes already consumed
> inside each skb, carrying the amount of bytes already copied to
> user-space, alike what TCP is already doing.
>
> The newly introduced 'copied_seq' field is accessed under the msk socket
> ownership in process context, and under the msk data spinlock in BH
> context only while the socket is not owned by user-space; updates
> happening while the socket is owned are deferred to the msk release CB
> via MPTCP_SYNC_SEQ. This covers the synchronization with IASN at remote
> key reception time and preserves any partial progress (copy) made on the
> TFO packet.
>
> Note that the explicit synchronization in __mptcp_move_skb() is needed to
> ensure that the TFO skb in the receive queue got its map_seq synched
> before the next skb lands into the receive queue when spooling the backlog
> at mptcp_release_cb() time, as the release CB synchronization will happen
> later.
>
> Prior to this patch, the TFO skb dummy mapping was always ignored, now it
> affects the 'copied_seq' initial update: be sure to extend the sign
> correctly of such mapping initialization time.
>
> The end_seq field changes meaning: it now stores map_seq + copy_len
> (where copy_len =3D skb->len - offset) rather than the end DSN. Helper
> functions mptcp_dsn() and mptcp_end_dsn() are updated to compute the
> actual DSN and end DSN from map_seq, end_seq and skb length.
>
> The out-of-window check in mptcp_data_queue_ofo() is extended with the
> unsigned distance comparison 'end_seq - ack_seq > max_seq - ack_seq',
> which also catches DSNs ahead of the window edge by more than 2^63 that
> the signed after64() comparison alone would miss. after64() is kept as
> well, since it still covers the transient case where ack_seq overtakes
> rcv_wnd_sent and the unsigned comparison becomes vacuous. The
> MPTCP_MIB_NODSSWINDOW accounting is preserved.
>
> Overall this simplifies a bit the __mptcp_recvmsg_mskq() and the
> __mptcp_move_skb() code and will also make possible the next patch.
>
> Co-developed-by: Geliang Tang <geliang@kernel.org>
> Signed-off-by: Geliang Tang <geliang@kernel.org>
> Signed-off-by: Paolo Abeni <pabeni@redhat.com>

[Severity: Low]
A few details in the commit message do not match the diff.  The updated
helpers in net/mptcp/protocol.h are named mptcp_map_seq() and
mptcp_end_seq(), rather than mptcp_dsn() and mptcp_end_dsn().

Also, both mptcp_release_cb() and mptcp_move_skbs() already test and clear
MPTCP_SYNC_SEQ and call __mptcp_sync_rcv_sequence() before calling
mptcp_can_spool_backlog(), so release CB synchronization does not happen
after backlog spooling.

Finally, should the changelog mention the new mptcp_post_data_fin() drops
in __mptcp_move_skb() and __mptcp_ofo_queue(), replacing u32 offset with
u16 flags (MPTCP_SKB_CB_F_OFFSET), and the new before(*seq, map_seq)
branches in __mptcp_recvmsg_mskq() and mptcp_recv_skb()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796629227.gi=
t.geliang@kernel.org?part=3D5
