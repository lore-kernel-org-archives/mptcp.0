Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439698;
	b=YrSZHBMfs4zqQHRQvPweT65PJnHT4QxBuXdRJPMlqeMeMs8KP7Rpm77pu/43GTt3+oTz
	 Fr0p+BARpc7/d3+ycKK/kiRFQU8X9Fc6cqux9jp9dNZPSWciyopYBVj7PRZq9DytDAli+
	 X1XNGZ2qAweLceRsPs8ojt6FYuuYMLQH3mrRWiAF+vEmnTrxy6n+QEA9D9aFjZsTMDQU7
	 U487TUg43dqqMOwdXTdPFvf7HquDEjTxXsoVylyRW0HTw63sziHJ3oCcCiE8AsfX0Y461
	 Raq8EV9z3+NGo/mkCZ2tVmH8uUc/PVVoeeT/BmhkOsV9n3udElDHPVMSfaihPhW4pOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439698;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aorm9CkBrbc0VH2Q8iGm6bhjNs4V54/5pHxAFCt78u4=;
	b=vcvImsiOH8BmhBx3YV9ZoqSC8UY+m4S+r44rQbtn5xVpR5WWeEa1Vv1iyq/PiuviBpjG
	 xqDUAMN4oYj8C6TAJa09tr4loz6zoNST+v9R0gsN7sPUMGnAf0CCXU+dNCjkIdO0WMF9Y
	 r2oq74WRZhsK7Ghu4lLVuvYoicoDjf6tZbOzvuXq1m7K1OyHVxETUWSDYOD2Q6P/eu0Ta
	 RozHhce1yCrkaB2JOjVV3qKbVY9QG8DRefGJSuyFe8i8u97rb88ScAqaurncjUxm3dtnR
	 MZh7Pn7iW2x768km3s50crrmpfz9Q2hzQ8wM8IRH2XN4StK7KKYQluOnCiqvsVb585w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPrZ82JD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190A1606A337
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 16:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPrZ82JD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDDCA1F0156C;
	Wed, 16 Dec 2026 16:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439697;
	bh=aorm9CkBrbc0VH2Q8iGm6bhjNs4V54/5pHxAFCt78u4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RPrZ82JDWAJQtku0Gy2gI/dh4415LEDZitPIku88X8Vczk7h47AgSoL/UNQuRkNPj
	 kzzx9VFs2Ko7LVPAISSQvZ5cWqKVpzfjwMck7qC9QHAVzLyuw5J3778uj3aWiwM1sV
	 VGzLKgPd1q2dmZGJ9bIm4UCj9dQDcUZ7NyBgskIRoLmaW/sQGHa1leSFAEr/m+wwkL
	 o+AWo4Uz91DmeMTpGEf35vDfNR1F0PjBs6AQsjMFIwCHizhMXZO5r2CYhzWsY/h5aY
	 jF/L4NVIrWOPJJVK/t8X7zdA4EvQcptJfDH0ItHUftFEZW0CBftMI08E0A+EgKpKb+
	 w7DDwBbc8wjiw==
Message-ID: <sashiko-outbox-273526@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 6/9] mptcp: let TCP send orphan data after fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-6-39063154cdfb@kernel.org>
References: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
 <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-6-39063154cdfb@kernel.org>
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
Date: Wed, 16 Dec 2026 16:48:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: mptcp_orphan_handover() doubles FIN_WAIT2 lifetime on
  fallback
--

commit a91e0b45fbe65500553998b4bb9abac8b67eba90
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: let TCP send orphan data after fallback

When an orphaned MPTCP socket has fallen back to TCP and passed all its
data and FIN to the subflow, this commit closes the MPTCP socket without
sending a reset on close timeout so TCP can finish transmitting any
remaining data.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/647

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 2ac132ea84cdc..98467231dbf39 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -2957,6 +2957,30 @@ static bool mptcp_orphan_keep(struct sock *sk)
>  	return false;
>  }
> =20
> +/* On fallback, TCP can send what an orphan gave to the subflow. As in
> + * __mptcp_close(), unread data requires a reset, also in the backlog: s=
top
> + * passing data to the msk first, TCP resets on what is received later.
> + */
> +static bool mptcp_orphan_handover(struct sock *sk)
> +{
> +	struct mptcp_sock *msk =3D mptcp_sk(sk);
> +	struct mptcp_subflow_context *subflow;
> +
> +	if (!sock_flag(sk, SOCK_DEAD) || !__mptcp_check_fallback(msk) ||
> +	    msk->snd_nxt !=3D msk->write_seq)
> +		return false;
> +
> +	mptcp_for_each_subflow(msk, subflow) {
> +		struct sock *ssk =3D mptcp_subflow_tcp_sock(subflow);
> +
> +		lock_sock(ssk);
> +		subflow->closing =3D 1;
> +		release_sock(ssk);
> +	}
> +
> +	return !mptcp_data_avail(msk) && !READ_ONCE(msk->backlog_len);
> +}
> +
>  static void mptcp_check_fastclose(struct mptcp_sock *msk)
>  {
>  	struct mptcp_subflow_context *subflow, *tmp;
> @@ -3301,6 +3325,10 @@ static void mptcp_worker(struct work_struct *work)
>  		__mptcp_push_pending(sk, 0);
>  	}
> =20
> +	/* TCP will close the subflow, as with its own orphans */
> +	if (mptcp_close_tout_expired(sk) && mptcp_orphan_handover(sk))
> +		mptcp_set_state(sk, TCP_CLOSE);
> +
>  	if (mptcp_close_tout_expired(sk)) {
>  		struct mptcp_subflow_context *subflow, *tmp;
> =20

[Severity: Medium]
Can mptcp_orphan_handover() double the FIN_WAIT2 lifetime when the peer
has already acked all data and the FIN?

__mptcp_close() orphans msk for TCP_TIMEWAIT_LEN (60s) without marking
ssk SOCK_DEAD, so tcp_rcv_state_process() moves ssk to TCP_FIN_WAIT2
without starting a TCP timer.  If the peer never sends a FIN, after 60s
mptcp_orphan_handover() still returns true with nothing left to send.

__mptcp_destroy_sock() then calls __tcp_close(ssk, 0), which sees
TCP_FIN_WAIT2 and arms a fresh tcp_fin_time() timer (another 60s by
default).  That holds the 4-tuple and timewait bucket for 120s, or keeps
the full tcp_sock and mptcp_sock alive longer when tcp_fin_time() > 60s.

Should mptcp_orphan_handover() return false when the subflow is already
in TCP_FIN_WAIT2?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-net-mptcp-=
misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org?part=3D6
