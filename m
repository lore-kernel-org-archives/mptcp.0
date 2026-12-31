Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712159;
	b=cYRTU3Edzs03cOgNTeWalk/8pinlv9mZnj4oHU3b5/QKDAtH8ymB8y8uTDMMsWV2USQ4
	 JtC9HaNO7QGqu8YfJp1JJ46hmvTk2OZGZELWBfP87EdUSODcCEVUROWdpfHYFCrj5sha1
	 5kPrsAfDy1htA5zonC7VXK2S6C/70qlz1ffHC7O4MDYDL+WO1Ca0hFVqV7bQ0Cr7Jaoqi
	 QZMw/2pwTIIIAI428A99D3cbGT0iLyCnw6D9WwSWCesZyLVsqRqWZdSDU8eqB3z9VPfw6
	 5Ul7+D0ZXgtIhU6jF6yikVcC1tBrduAeVXkmWDdYAsStuJMbnjIRq03ifqLUTX7fYHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712159;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=X6fTWNKxawcjJqONtRT9lLlY7ikF8P75CxoUf4KgPCU=;
	b=gG6DtiEz4KqiLvnFLflDXM3coLtw4l3sF4Djsj3pyzAwq8z6k/ul/7PxVOdZ4rCaBRcF
	 KzZxvl3kju4Oh3krA1KOwll4jCcwkZM2kjIBuyw5J7U91nfF3LRlPK3gQR9j0/YJucBdg
	 fWPWkrsCssMAx91Wp2I7nS5tzHTXrwmD/LXAd3TDHPYRtgrairEVy3mlo4aufZdVisWwy
	 J6qFxmJl3ai2bWarfwmLDwBjvm1Mg6IWuh2lvQcg5lV5PASNlPfbFUrsIdq9LuDFdUqkr
	 83sQ/ECQZdGQ6QGVwTQgc1NDj2xyKA1ZX84OmziWrvWz7EpFqoES9Jympx/HtbIntyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAkjrPRB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5AD606A31F;
	Thu, 31 Dec 2026 10:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAkjrPRB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50F021F000DB;
	Thu, 31 Dec 2026 10:15:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798712159;
	bh=X6fTWNKxawcjJqONtRT9lLlY7ikF8P75CxoUf4KgPCU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=oAkjrPRBXAcYPk52RvqwXV8U9ilteH5Pp8Dg60I8OSYf3ajWmThKBvKJc/Kbh7PQq
	 wJRX6WU+C0GBKtzZke8xeEluG5WXId+yuezbMd7K03OSMHOjXsy6vBNopra15UI2rb
	 VoY9drVGH0ovWUH+wto2WFwjijGZDTvP+VcaogRlQ6Ll5ALbEbZ2J3Smq8XI6IKlvV
	 iiAajDTBXvOhQX6vw1648PgOsyb53ulGzXMc3f4SfR9SZ3sjGoe5nTCriOeL8ImpnD
	 8F0Eg5sLQO+UqwydC1ofqBoekbTZu0HWFUM+V0olYhzpVAayUPMxXQo4L+sjDb7u2K
	 prv7R94XUdYfw==
Message-ID: <0d6f14a9-c3fe-48c5-b465-548a288af5a8@kernel.org>
Date: Thu, 31 Dec 2026 11:15:54 +0100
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
Subject: Re: [PATCH net 08/11] mptcp: don't pass unmapped data before a reset
Content-Language: fr
To: netdev-bot+sashiko@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, cuitao@kylinos.cn, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, stable@vger.kernel.org
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-8-ab56669a26ee@kernel.org>
 <179867515474.2435140.10967049912695982730@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <179867515474.2435140.10967049912695982730@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 31/12/2026 00:59, netdev-bot+sashiko@kernel.org wrote:

(...)

> [Severity: Low]
> Is "v6.1 and older" the right range here?
> 
> The v6.6.137 and v6.12.85 tags don't have mptcp_init_skb() either. In both,
> __mptcp_move_skb() in net/mptcp/protocol.c still does the __skb_unlink() and
> sets MPTCP_SKB_CB(skb)->map_seq.
> 
> If the new check is placed before __mptcp_move_skb() in these trees without
> the rework, map_seq would be read before being set, and kfree_skb() would free
> an skb still linked on ssk->sk_receive_queue.
> 
> These tags are a few months old, so mptcp_init_skb() may have been backported
> since then. Could the range be confirmed?

The local tags need to be updated then... Yes, it is the right one:
mptcp_init_skb() is in v6.12.93 and v6.6.143.

> The own_msk parameter used by the new check in
> __mptcp_move_skbs_from_subflow() is also missing in v6.18.20 and older. Would
> it be worth mentioning that in the note as well?

No: in these versions, the data is never moved while someone else owns
the MPTCP socket. This condition can simply be dropped.

(...)

> [Severity: Low]
> This isn't a bug introduced by this patch, but does the description of this
> counter in net/mptcp/mib.h still match when mptcp_dss_corruption() increments
> it?

Close enough: not worth a patch.

> [Severity: Medium]
> This is a pre-existing issue, but can the receive side of a single-subflow
> connection stall when own_msk is false here?

Only in theory, see the notes: some data has to be dropped just before,
because the backlog is over the limit.

(...)

> [Severity: Medium]
> This is a pre-existing issue, but can the EOF be missed if the skb going past
> its mapping also carries a TCP FIN, and the fallback succeeds here?

(...)

> The notes below the --- line mention that "mptcp: fallback: map the data past
> its mapping" is going to be sent to -net later. Is this the case it is meant
> to fix?
Yep

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

