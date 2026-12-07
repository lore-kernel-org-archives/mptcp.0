Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638165;
	b=m2fPrTAHAlGHdDvDhio1/DZZI67S2+cv5KwMsiXnU3JSRjopgr7Y2xDfDjrcz83qU66R
	 cZ0NqiXo0nuObkyf2c82Mm4EhY5vRIi9f7T+hH0AFJI3DjcwTfYsIHyBR0J6tigiiOqNO
	 wp7oFL8oyF5cjbLAI2t1R1GQS8m8XeaYGBr+xjhjQqFxLmaFV36i+ApcpcYzKsdb+wOIx
	 70qDZPkp+8qDRrUG0rvp77fyBnw3qW/kTwJLhzmcWSnsU9oZ9fDhbz5COuafG8IoLqUVB
	 HFwUqXwVgqkqZJqf4jTzMZcUd98n+JVBT/z5Bw/9Yw9OtkseG+Ye/LPf/7Tr/sBCP8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638165;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=nzA9HLohCP/0vCppoxz3HQYxuSufvlire3F0wNQhGXU=;
	b=J1Q6mhN4eOPqldihEJVJ7wkKBPs4Q7x9wZqu9hQjAP4iao10iz/37cUwFervA45Xh9Ja
	 QCtPKvF7jKcCywFT8FmtsjD/wACIhHdlMrB1POHV9zHUrWpYPKGdfI1X/p70BYxM80YdD
	 dtsaPllIb+kEZ4T403nswA6pRrauQY5gzztez2kp2vk966u27rELWIJh+jQNWyCE2E5H5
	 YIYCdi2SKZW5hG6lXAhYPBe8mt4G4ra8juBVXvNHIWrjjW1uKLyX9GsJ34jrBu/lH3O/v
	 mkI7Lww2QJqFdzVES2FLNC57AiTxVQUZ2F52Xr9GxrReM8HK/K9tbl8mPOCrGjNwZxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GZ6az/aS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68EAE606A31D;
	Mon,  7 Dec 2026 10:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZ6az/aS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6B6A1F00936;
	Mon,  7 Dec 2026 10:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638165;
	bh=nzA9HLohCP/0vCppoxz3HQYxuSufvlire3F0wNQhGXU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=GZ6az/aSqiM49oz2C6l9xfOvZCAX8r6C0TMen6TyBGgHQfk1/tJVUlG2ozi4Nu/91
	 cZS1MQ4Gl6Lw/Ny9SF4sdByuiznpqaiIpNAeuMtN5do0+tplXUuIBy9gXTUdw9bS2Q
	 Sh5Ziv3oYKO2RwHTClJ8i0fWnKQPt++AxvTJisR7JFtvxeEYUEz3akcVFNCJZwX9c0
	 bW9x639CF5bEbgFuxUDVZfjaT6XTinsnZZB+zOycq+pp9RbLoOS/goJBRvdij+fw/F
	 rd7xCswDoll08WwMzsfpH6oeiCnmmZpVOt6swAY8tnhbqbQBdodgzLCRd+Us0pUE7s
	 vj1l2hLmUet2g==
Message-ID: <d3ead083-f520-44c4-bc4b-5a9c7131389e@kernel.org>
Date: Mon, 7 Dec 2026 11:09:19 +0100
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
Subject: Re: [PATCH net-next 02/10] mptcp: pm: don't drop an RM_ADDR behind a
 pending one
Content-Language: fr
To: netdev-bot+sashiko@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, liyonglong@chinatelecom.cn, shuah@kernel.org,
 fw@strlen.de, netdev@vger.kernel.org, mptcp@lists.linux.dev,
 linux-kselftest@vger.kernel.org
References: <20261204-net-next-mptcp-misc-feat-7-5-v1-2-1449de51adae@kernel.org>
 <179650824815.3148.6653715043111591603@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <179650824815.3148.6653715043111591603@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 05/12/2026 23:04, netdev-bot+sashiko@kernel.org wrote:

(...)

> [Severity: Medium]
> Can ids still be lost for good here? rm_list_rx is a struct mptcp_rm_list,
> which only has room for MPTCP_RM_IDS_MAX (8) ids:

(...)

> Would a pending bitmap of MPTCP_PM_MAX_ADDR_ID + 1 bits work here, like
> the existing id_avail_bitmap in struct mptcp_pm_data? It is 32 bytes and
> covers the full id space. It also removes duplicates by design and would
> never need to drop an id.

It would, good idea, but this is not a regression: we had the same
situation before this patch, plus all the IDs of the second RM_ADDR were
dropped. Removing more than 8 IDs at once, is not common, and a known
limitation, see commit 607f16ab462b ("mptcp: pm: kernel: allow flushing
more than 8 endpoints"). This can be improved later if needed.

> [Severity: Low]

(...)

> The commit message notes "The netlink events are not sent for the dropped
> ids". Should the event still be sent for the dropped ids? If not, should
> the uAPI documentation describe this new condition?

No, this is on purpose, as suggested by this bot on a previous version
[1]: userspace is not told about a removal that the kernel ignores. It
is not a regression and can be improved later with the idea suggested above.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

