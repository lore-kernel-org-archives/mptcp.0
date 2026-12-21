Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838429;
	b=ZEd9doKPHoxGcF1C7CRgxGNyx8NeHpL7FlJNJP1Ew2u6nKAWmCCZShyfdDJgRWszNVyg
	 FX0jsqCWi5DaNDeYKcgkYupgCtv2rk+afuDq62goJ8yY2Iyg/TAOkvyPa665nIQ5I6+lo
	 cDuHHTVMtsobb7JE9jOzW2kk2QGjHZEdKpixrwV0fVzMT3vhwTJCzX5tcFrCwoYyed7Mx
	 leNRoo+TOT6DIkdoHDi65wMfsx4i2cjS4Xz/d3t4QTOiFs59kMySpULwLqG2yYQ2qcSem
	 wZyXqUI9zHwrtQ91SAAT6OAe5Yd09LvVIvvEplqPpiprUG+BmUmSr5x/AjK9YvRhXVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838429;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Type:Message-Id:
	 References:In-Reply-To:Subject:Cc:To:From:Date;
	bh=VxXeD4tuGBCjojBi+OGGQk9M+DLjhSNHScn9HF3rz8M=;
	b=Z0Jt0vB/ydU4LdfdDrHep5HN24biVvlSLO83edKia2ZIFrH7NjDkjS8XKfkDfF2tZh7D
	 gX5YzntJBqgRzD5o3+umS62kdUOxQtfL720hvam6w3ymLSJA2DXvJYIC2Kh9t5WqPq6pY
	 mpEZZdZS2Cf2VwU/oqPW2AbD6Ayh0ptjFwMQ1q9pyN2D6f9oVowWwCaJKlfL/E7CMM6ZQ
	 S02apVmd404qFZTTy63uCxk/wKX0Mj+mFRsYmA3c+FbkQ94S4+31WYk3W+dqifa3k8vV5
	 wdAMc29yiF2equv/iBH9NSiG8M8MxI1Up7cbMyxoHJjKDKjkVDSZ47lOd7jcrKZIKyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="DfqEAZ/U";
	arc=none smtp.remote-ip=95.215.58.75
Received: from mta1.migadu.com (out-75.mta1.migadu.com [95.215.58.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4132D606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 07:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4132D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DfqEAZ/U
X-Envelope-To: mptcp@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=2AinPea5n8cN+RzyW4ihtSMC1ouszQP4kfm40MJqR6Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797838427; v=1; x=1798443227;
 b=DfqEAZ/U5TSUEWmkRFX5Aac+ScMvqlFD5EgN+wOyHizhiCtTBrqnMDcz+iFfryGTalk0OXSh
 WO6G+z8NlBwH6YFVB+19dWsRnYYrNSJK1HQ2MsJgOQFhVZVw/q5LVLM2juANd759+qLfXqSSf26
 XVk/t6XQKSIyTCCLG6aJwxyQ=
X-Envelope-To: mptcp@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 8b677fff85b4e1ba;
	Mon, 21 Dec 2026 07:33:47 +0000
X-Mizu-Trace-ID: 8b677fff85b4e1ba
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Message-Id: <DNQ8J7DKJC91.38DVO24GYG83B@alps0.migadu.com>
References: <CAHemDTstqmj4yFaRPtNaHhr2wSFWnEATZBY8hSgHVyCw+k7B-w@mail.gmail.com>
In-Reply-To: <CAHemDTstqmj4yFaRPtNaHhr2wSFWnEATZBY8hSgHVyCw+k7B-w@mail.gmail.com>
Subject: Re: [PATCH mptcp-net] mptcp: diag: do not dump a released subflow
 context
Cc: <mptcp@lists.linux.dev>
To: "Matt McKeever" <matthewmckeever767@gmail.com>
From: <gang.yan@linux.dev>
Date: Mon, 21 Dec 2026 07:33:46 +0000



On 2026/12/19 18:52, Matt McKeever wrote:
> On Fri, Dec 18, 2026 at 5:18 AM <gang.yan@linux.dev> wrote:
> > However, I found that clearing icsk_ulp_data directly is not
> > straightforward, because it is accessed by multiple MPTCP callback and
> > protocol paths, not all of which use the same RCU synchronization and
> > some of which assume that the context is always present.
> 
> Yes, that matches what happened. My first version, sent privately,
> cleared icsk_ulp_data in the release paths. Matthieu found that it
> crashed with a NULL dereference in subflow_data_ready() when a listener
> was closed while the client was still adding subflows: the receive path
> uses the listener's context under RCU, without the socket lock and
> without a NULL check.
> 
> > Maybe a more general fix might require coordinating callback teardown, socket
> > and BH locking, and context reclamation, I guess. And this would result in
> > broader lifecycle changes and could be difficult to backport to stable.
> 
> Agreed. That is why this patch only touches the diag code.
> icsk_ulp_ops is always reset, with the subflow lock held, before or at
> the time the context is released, and subflow_get_info() already takes
> that lock. So checking it there is enough for this reader and is simple
> to backport. A general cleanup of the context lifetime would be a
> separate and larger change.
> 

Thanks for the explanation.

Reviewed-by: Gang Yan <gang.yan@linux.dev>

> Thanks for the review,
> Matthew
> 
