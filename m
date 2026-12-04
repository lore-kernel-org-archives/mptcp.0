Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351070;
	b=zJjhaxFes+BQ6jCdn4YLnX2T71JVo9ciEmDvw1h/k/3J9rwcJWiS0C/Oikmqgck6uop5
	 0wH6XM2ryOZZTv1UKBIwg7YpMsub1b1/UsAhX4/sZ4IQp1iZ/u4b5PXoCOIpNxy7ptQTD
	 4pXGVtnSoC+3vqSAFd1fQTKyZBqbyEF4V/xv3V6CFFYT82YB0aAGSM9tqgu7vX5Fbc2eV
	 rCKWq7ORkehCwvVKI/p4Mno2JymY8yz8CLMiSkSNtRTf1i4B24T1iWu1QQGTLlGsKNAy6
	 iIzn4dy0keGEt3Yocvia0Uz83VDN0NXXg1Q9WHM9Zp9ZX1DQe0IeZkZiBDXF9Iieo5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351070;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uT31AFKdDW1L+JAvxtlTazHdxiDtQLNGoUld67oLDMc=;
	b=E3FBfDr4nhDIFvnbaOBKFhvbEoOjsg/KObzL7uURNYvUl6mPuydVWUiRnhft+Mmx0jQT
	 3XRRevwXjkUG+11uodmPeDgi5mxg1VMZO9vppZwi1SrSPgch8O9Ai1COuF5HM5XSlyZfG
	 3/DZbsH6dSx4zjll3Jopz/nn3dhyA6kLk8MO2ZdLOSIOjRwUFBsRezz56Z+IplACVdzrl
	 Tf5OewVMs+vOl4dZiikveK6r31HQVFt80kBEc0KQOLbKwSQT5qRsB6jHrdN2b/rdtWPa3
	 t1BzJcj+MZv8HTd0E2SDeTqsdhdrKlWIsXwYdtRIOcFA4gqe/Jz+L5JUWndkpFJLtuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jB6tQLwv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73DB606A335
	for <mptcp@lists.linux.dev>; Fri,  4 Dec 2026 02:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jB6tQLwv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D3C21F000C2;
	Fri,  4 Dec 2026 02:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351070;
	bh=uT31AFKdDW1L+JAvxtlTazHdxiDtQLNGoUld67oLDMc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jB6tQLwvYZznDBNGEuXBLBoFYXX3EF4wUFyrWydHxyEC4iedoBE314hrDkKwIrwPJ
	 NzNtEozgqV9jQH6ge0/I2ztQZlkdwxSn7jhd41iO9ujtK80S0kLJGcQP9xQJE/MIIY
	 +RQzsSZAU9PUiSfg5+hizDzcXcRXh7H8wcSJghw07UHHGWJLzou5atmQPxXi61Iues
	 ZwbCMsri5Y6eW++gJId/AygWNQ1mjR6mMbjpHSiL/09HmGg1o/PXwGyLR0niQJFuiN
	 AF3mDcfsgUC6ZQ3JYk6z1Bx0GJBRvN53sz4D350u1dxTRjwvIhnf+JKAIo1qFhb/6a
	 n7oQ+JahUyJiA==
Message-ID: <sashiko-outbox-248969@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net] mptcp: check app-limited status on subflow
 sends
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lin Lei" <llleigoing@gmail.com>, "MPTCP Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261204020611.3657002-1-llleigoing@gmail.com>
References: <20261204020611.3657002-1-llleigoing@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 02:24:30 +0000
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
- [Medium] mptcp: mptcp_sendmsg_frag() falsely marks rwnd-limited sends
  app-limited
--

commit 3acd5a37eb2a86bad7ee6c03d87d8982b48df0ea
Author: Lin Lei <llleigoing@gmail.com>

mptcp: check app-limited status on subflow sends

This commit adds a tcp_rate_check_app_limited() call in
mptcp_sendmsg_frag() before appending payload to a subflow skb so that
sparse MPTCP writes mark the subflow as application-limited.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 550e7aed42a86..f3950d55c3b3d 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -1536,6 +1536,8 @@ static int mptcp_sendmsg_frag(struct sock *sk, stru=
ct sock *ssk,
>  	}
>  	copy =3D avail;
> =20
> +	tcp_rate_check_app_limited(ssk);

[Severity: Medium]
Can calling tcp_rate_check_app_limited() unconditionally here falsely mark
receive-window-limited bulk transfers as app-limited?

Unlike plain TCP, MPTCP buffers unsent bulk data in msk->rtx_queue and
clamps subflow enqueueing to msk->wnd_end in mptcp_check_allowed_size().
When rwnd < cwnd, the subflow write queue drains to tp->write_seq =3D=3D
tp->snd_nxt even though unsent data remains in msk->rtx_queue.

When an ACK advances msk->wnd_end, ack_update_msk() -> __mptcp_check_push()
pushes queued data into mptcp_sendmsg_frag().  Because the subflow write
queue is empty and tcp_packets_in_flight(tp) < tcp_snd_cwnd(tp),
tcp_rate_check_app_limited(ssk) re-arms tp->app_limited on every ACK.

Under BBR, those false rs->is_app_limited samples prevent
bbr_check_full_bw_reached() from exiting BBR_STARTUP and prevent
bbr_update_bw() from lowering the max bandwidth filter when link capacity
drops.

Should this check account for unsent data queued in msk->rtx_queue before
marking the subflow app-limited?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204020611.3657=
002-1-llleigoing@gmail.com?part=3D1
