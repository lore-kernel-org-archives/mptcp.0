Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809761;
	b=wtBX78Mm8bW9IlMH/kTtHlGSMqQQPyAZkIy86h+gL3qvq8Uyb66STY2ZQlnPqvPUK/Dk
	 RJU//kCjVOMhTQ3fS2DWKfh6Sz3vZ5l0XEgl/Vimmp+81TW2K/ZaRYrq0QuW5jmnAYpEq
	 W86a/pFwvLsPSb2zdSMRtexREpARgqMRGAOXXnb2MYTfd6Mq5Ja0npjwGdefs3nA34Rqe
	 43vtztxftT9G5guKkGCTaAzBcAE3AiZXR+1KqXkaq9bvIoDYH94ky879tYHMPCGsXpYdP
	 IGtyME0tKpPT3RXVC5gimoIYbiIakJ8gKN0Nfi2Z8gRiIonwZmusLqpWdNAnemv/D5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809761;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MrEXJ1UO70BTI0RwyQH7uZuDnJfCp0iC69XPm6xTmxA=;
	b=NQ/x/8xf3mhTh3MWQTnmwKjPjr1TmQl3zSoc+fzO4EvotaNf9Hc+9ZbX5RApxTQTD/wx
	 3ZWxRyUzLfrXwJALQCkZjQSzmB0rMmtf7otiPu5XaCHnMt80THNofCWAhwxkf+wgyDVAe
	 f+K0xoRwtsy5h+/9sL4sOe37hUouyrhOC0XMKMifCRMzYNbxFi1coUaz8BtReCccwAAsA
	 QAWDFmbFdRowPn+a8xOkBdpVucpQAZsb60rUWNiG8toq0mRzaSZKewd5XzvDvxQsE5FND
	 u0nxm0CK5/OyGYR4M1D981TD+Ucl3EQcrSnpF4umSyfL+kRou/mV5sogbcTg3rdW27A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAWAIN6M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8AF606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAWAIN6M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 140EA1F00A04;
	Wed,  9 Dec 2026 09:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809761;
	bh=MrEXJ1UO70BTI0RwyQH7uZuDnJfCp0iC69XPm6xTmxA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UAWAIN6MnmyAmGjcJ2xeLyBH56Nq4r1eecP3irzb4xKxGFweFTgQwzLBkifCGSSw+
	 86WSsXQijaE11cpM8y1ney6pz52OqN/CZhoGz2WU1s4HcBi/tUEsOjYfCCwnsYP3aW
	 QuZN9HcKx506inecikqhyODW/6YzTcGzXZgR/TpN4p/pWmq0oYNtUeSqDCfl0tDgZB
	 AaMR/EXSRBmQVAiU+k6ZYPjkAHEfwtFoxdOdhyKxYMvehRpj8+IwBFi0CDLYoXJEk2
	 dvfHWlRbz+wPZvH7sbbb7BcwtW0KivBoOQAs/icsF/ZV9lJHJmwfzL+3dNvBYb69lM
	 RJdNH6mjPtf+Q==
Message-ID: <sashiko-outbox-258439@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v14 05/11] mptcp: widen data frag fields to
 u32
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <bfb8328e0f868551211102211523b76a6d87ad0e.1796808587.git.tanggeliang@kylinos.cn>
References: <cover.1796808587.git.tanggeliang@kylinos.cn>
 <bfb8328e0f868551211102211523b76a6d87ad0e.1796808587.git.tanggeliang@kylinos.cn>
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
Date: Wed, 09 Dec 2026 09:49:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: commit message misstates data_frag size and 64K-page
  behavior
--

commit 4407bc901b90328fc3efc2f64a67835be2f87500
Author: Geliang Tang <geliang@kernel.org>

mptcp: widen data frag fields to u32

This commit widens data_len, offset, and already_sent in struct
mptcp_data_frag from u16 to u32, along with the related fields in struct
mptcp_sendmsg_info and locals in the retransmit path.

> The data_len, offset and already_sent fields of struct mptcp_data_frag
> are u16, so a data frag can not cover more than 64K bytes. On 64K-page
> kernels a single page already exceeds U16_MAX, and the page_frag offset
> can grow up to 512K, so these fields can truncate.
>
> Widen them to u32. The struct size stays 48 bytes.

[Severity: Low]
Are these two claims in the commit message accurate?

On 64-bit, struct mptcp_data_frag was 40 bytes before this patch, not 48.
Widening data_len, offset, and already_sent to u32 adds 6 bytes plus a
2-byte hole between eor and already_sent, growing the struct to 48 bytes
and adding 8 bytes of inline overhead in mptcp_carve_data_frag().

On 64K-page kernels, SKB_FRAG_PAGE_ORDER is get_order(32768), which is 0,
so skb_page_frag_refill() allocates a single 64K page rather than 512K.
Since mptcp_carve_data_frag() places struct mptcp_data_frag ahead of the
payload, data_len, offset, and already_sent stay within U16_MAX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796808587.gi=
t.tanggeliang@kylinos.cn?part=3D5
