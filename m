Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270553;
	b=5mwkoFV5tbA11G+1TrscYMlNFVikeUWcroo9UesLdn/lVddvZH3ti5H6vYdgyUfsDZx6
	 1fxF7rW5G6vZQJs0/afBAv11ktkaEd86Khx6j4G+O8RiBzrB1vg/C9W7JYWIvPkRr5XkU
	 gAjxM6gOaLr0DgxwIk/X9wUqJ/3ojwmDQK74dBtYhDnUGWv2zkDTj4AJh2JiqMsuLpQa7
	 uQoMctjjktqI9p2ugENxFxZ7QOgQNNvU/oTaDYdi91FK/rt0WNiomTgYTUpzYrOlhfd/z
	 cmSRRC9w6YvAlvI4HXu/QoHjWxCpWCNF9B8s1ETlfYyWHdHsb5cjtK342NvC/yzbbEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270553;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3xYmYlI6y45gEp+JJnGUaC0ZG4hYYo/R3hDSxwFY+v4=;
	b=q2pUdQvFHcuRWdnyfx8VoNkz8lmvA0kHerHyOzSifftMKhVWsjZr3GjA0Jm8xuswfr2n
	 7hYRog3T+rc40HpY+874yeQmua6UmOmX68v09hFZBTKCNfrordE3zS1V7/nwcMJOcZCU0
	 Y8ezO4AjKrIKteXjXxqPUJdGe01B8Aqxl2QstXvQSH1XGcNj8GPldEtvJi7v2213Ugo2E
	 ddh2jj2thBx7SBk3wx8po3yXL9IXMqsMLGQ4sz1XJETX8dve7HcIAq/urFwwE1sfktaM0
	 lXuN4b6SB3ep3pMkASj0zuLhhj+uF47hluhhnP/JyrkCRzC4VsHtOvdr7WFXeFtQ3mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEp0XEC7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1190606A322
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 04:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEp0XEC7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 777011F00893;
	Thu,  3 Dec 2026 04:02:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796270553;
	bh=3xYmYlI6y45gEp+JJnGUaC0ZG4hYYo/R3hDSxwFY+v4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OEp0XEC7mveQHGAY3GvNFDzVtN7vM0fbPXPw2DgXjXjyrWpZ9KFB5fAlZAcUn8TQk
	 t4LVrobVrYOngormzx1SsdT99dBmOCUdy0S2RmpRidwvweHOySuD3bIUKMOS7IJhCK
	 jAMxTQbhocpZbITiqeK95yCjvnCdW3gchFyKwZpJmxDa74kmB4JOYDgUwil2E/IetB
	 bqq5ZAKy27k5FUnXjgiuaKcYsgmtBR86pufe5fyjc/slbnRKBbN8sXAA2oU0DdEnnc
	 RF1PmpwTX17Ajrbn5IES/o+/8zqsgvLdxOBXSDkBKkZYFts/eavjV35B7CWovjENYT
	 XUtFCbmUyzTKg==
Message-ID: <sashiko-outbox-247139@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v9 1/4] mptcp: track app-limited state in
 mptcp_sendmsg
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <c3e60721e7f0792f7860d3a8eca19803bbc1a50c.1796269554.git.tanggeliang@kylinos.cn>
References: <cover.1796269554.git.tanggeliang@kylinos.cn>
 <c3e60721e7f0792f7860d3a8eca19803bbc1a50c.1796269554.git.tanggeliang@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 04:02:33 +0000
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
- [Medium] mptcp: stale msk->app_limited across pushes in
  __subflow_push_pending()
--

commit 78a7bf230ea83e645dd5621be256b86ac1607b21
Author: Geliang Tang <geliang@kernel.org>

mptcp: track app-limited state in mptcp_sendmsg

This commit checks whether the MPTCP send queue is empty at the start of
mptcp_sendmsg(), records that state in msk->app_limited, and calls
tcp_rate_check_app_limited() on scheduled subflows in
__subflow_push_pending().

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index b9c6e5a615c8b..56ecb38652d9b 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -1815,6 +1815,9 @@ static int __subflow_push_pending(struct sock *sk, =
struct sock *ssk,
>  	struct mptcp_data_frag *dfrag;
>  	int len, copied =3D 0, err =3D 0;
> =20
> +	if (msk->app_limited)
> +		tcp_rate_check_app_limited(ssk);
> +
>  	while ((dfrag =3D mptcp_send_head(sk))) {
>  		info->sent =3D dfrag->already_sent;
>  		info->limit =3D dfrag->data_len;
> @@ -2112,6 +2115,20 @@ static void mptcp_rps_record_subflows(const struct=
 mptcp_sock *msk)
>  	}
>  }
> =20
> +static void mptcp_rate_check_app_limited(struct sock *sk)
> +{
> +	struct mptcp_sock *msk =3D mptcp_sk(sk);
> +	unsigned long flags, cb_flags;
> +
> +	flags =3D READ_ONCE(msk->flags);
> +	cb_flags =3D READ_ONCE(msk->cb_flags);
> +
> +	msk->app_limited =3D msk->write_seq =3D=3D msk->snd_nxt &&
> +			   !mptcp_send_head(sk) &&
> +			   !test_bit(MPTCP_WORK_RTX, &flags) &&
> +			   !test_bit(MPTCP_RETRANSMIT, &cb_flags);
> +}
> +
>  static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
>  {
>  	struct mptcp_sock *msk =3D mptcp_sk(sk);
> @@ -2142,6 +2159,9 @@ static int mptcp_sendmsg(struct sock *sk, struct ms=
ghdr *msg, size_t len)
> =20
>  	timeo =3D sock_sndtimeo(sk, msg->msg_flags & MSG_DONTWAIT);
> =20
> +	/* is sending application-limited? */
> +	mptcp_rate_check_app_limited(sk);

[Severity: Medium]
Does msk->app_limited stay set across subsequent pushes after an initial
send on an idle socket?

mptcp_rate_check_app_limited() updates msk->app_limited only at the entry
of mptcp_sendmsg(), and nothing clears it once data is queued in
msk->rtx_queue and pushed.  When a large mptcp_sendmsg() starts on an idle
socket, msk->app_limited is set to 1 and remains 1 across wait_for_memory
pushes and asynchronous ACK or NAPI pushes (__mptcp_check_push() ->
__mptcp_subflow_push_pending() -> __subflow_push_pending()) while unsent
dfrags are still waiting in msk->rtx_queue.

Because MPTCP spools dfrags into each subflow in bursts, an incoming ACK
that drains a subflow's previous burst leaves that subflow with no queued
write data right before __subflow_push_pending() copies the next dfrag.
Seeing the stale msk->app_limited, tcp_rate_check_app_limited(ssk) marks
tp->app_limited during bulk transfers, causing rate-based congestion
controllers such as BBR to treat non-app-limited delivery samples as
application-limited.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796269554.gi=
t.tanggeliang@kylinos.cn?part=3D1
