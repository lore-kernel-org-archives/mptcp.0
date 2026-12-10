Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941136;
	b=aEQF47CRFDTGqHw3sIxxqzv3jejFzOy6prvX7hOK3r7yJXIsDqO5rPIaQvXItPmLbSoH
	 SJRc8os95pZ/2dSU3DsmFcjSSLiNuhMiwc48lb+36TLEtQjU6PtziVNmJ+CO6cnLBFItl
	 /2RV2rE9JDXDOyYyzMLTmB+Jids4dr8I2mASKVhVzkqx9XABqshhKrTxrZFSXUOPIXG8V
	 W3vhcgdnkjuqPLQ+J4aow0+Dz5DDn0GQ5nzz1G/DwHBgM1riaz1vOoA6evhE6AZAUF1ZV
	 BPL65GgpCe/hJG5KQ+pc8bxNhNmZmXpB2FPcrEHJCzFNy7dAqPYcFpsaRwosWsCMKjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941136;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RWDppW47lVQUj7LkrNiTQMTcmDdGDYXxYA8Ofoua8yk=;
	b=ihMjvxDuVbEgrUI6O8Qx8/su+u/TRB9mIXZCgm+OIYZHc2hSjn9m9WvmMuCglbje65ig
	 3ROq8T16W004hkk61wlrplRv23e5G+YrDZG4lA+6mz65hTh723XOzOWdoCpTmbJZQ6NDM
	 jr8rC1erEYA6rUw7w9qNa14bYZv/57hiE+EeQTzLGlq6eLxl1WcVwdhik54y4KWY0XlON
	 QlJwHOlkKZSYw4k52W9nLonJ7qeHUwqpbBankrzBryaGIep+xfGOWG3U8oe4DdGbvXgxk
	 0dw4k8LNycf+OfJG309cB4U0lwRYKy+UYeNZh1mt3MvkJgAAPZCr+MkDQAZ11wObpUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gX68pwAs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1BF9606A31A;
	Thu, 10 Dec 2026 22:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gX68pwAs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E4141F0092B;
	Thu, 10 Dec 2026 22:18:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941136;
	bh=RWDppW47lVQUj7LkrNiTQMTcmDdGDYXxYA8Ofoua8yk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gX68pwAsOQ0ZJX7Sy5QLpAlazdoMsByyTbkdmBIzv0KS1CK/yDcTBVTUXEEoIGPmf
	 ot4ewvq+c9w0J7QmjwxVJw5Mz1lRbU1aHaPnkxtv0v1ZeYhVXj4ZXomqlMmBc5duhP
	 QNLVyOzjiHxC8dKhhRRlX9EUY/szFbgiC19HKhubrrRj5btxAxVstOn1RRyI1ptHXt
	 v3N2qKf6G0OWB5pUK8AVSgt2iYipAyTj5FRlc6eKcwDURetUQQ+rbPTf/Mg1AzQMl/
	 rWoLImYxBhfHOh9W/HBQCyPHgFaiHIGya1GVQCop+Bf5o83QdKA2exas8Ec4c47NEq
	 PBOSZwyadTTwg==
Message-ID: <2543c7b0-c201-4374-ade3-107e12b0816f@kernel.org>
Date: Thu, 10 Dec 2026 23:18:44 +0100
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net 2/9] mptcp: reset the subflow on abort after fallback
Content-Language: fr
To: netdev-bot+sashiko@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, stable@vger.kernel.org
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-2-60e7d20d3bb6@kernel.org>
 <179690876324.3148.4421568496277969742@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <179690876324.3148.4421568496277969742@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 10/12/2026 14:19, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Low]
> Without this early return, the loop below skips only subflows in
> TCPF_LISTEN or TCPF_CLOSE:
> 
>     /* Some subflow socket states don't allow/need a reset.*/
>     if ((1 << ssk->sk_state) & (TCPF_LISTEN | TCPF_CLOSE))
>         goto unlock;
>     ...
>     tcp_send_active_reset(ssk, SK_RST_REASON_TCP_ABORT_ON_CLOSE);
> 
> Does this now send a RST on a fallback subflow that is still in
> TCP_SYN_SENT?

Yes, as without fallback. This is harmless, and fixed in both cases by
"mptcp: no fastclose reset from SYN_SENT subflows", in the MPTCP tree.

(...)

> [Severity: Low]
> Fallback subflows now also get their reset from mptcp_do_fastclose().
> That function always uses SK_RST_REASON_TCP_ABORT_ON_CLOSE and never
> increments LINUX_MIB_TCPABORTONCLOSE.
> 
> include/net/rstreason.h documents this reason as:
> 
>     * @SK_RST_REASON_TCP_ABORT_ON_CLOSE: abort on close
>     * corresponding to LINUX_MIB_TCPABORTONCLOSE
> 
> and __tcp_close() always pairs the two:
> 
>     NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPABORTONCLOSE);
>     tcp_set_state(sk, TCP_CLOSE);
>     tcp_send_active_reset(sk, SK_RST_REASON_TCP_ABORT_ON_CLOSE);
> 
> Is it intended that the tcp_send_reset tracepoint reason and the nstat
> counters for fallback connections now differ from plain TCP?

Yes, they are now the same as without fallback. This only affects the
diag.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

