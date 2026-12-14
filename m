Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274347;
	b=plkeIyDCOtKW8v5jk0YsklD47QKIdILQYKeeMOqkY8dx2I8DXLyzFTria2GGmUyxrE+Q
	 Xw+KdPh6ykYUrx470+kOLEd7DaLrj697SQvYbOZnTiAk06BUyFRQfhRWoDn33GyJhazBk
	 8fxoyR76pO1a+D2C4V4/oXTqKS7BFq9ASeyjc7ilAYOtNBvOyAYuTlhjYaNxK/hGgo3E5
	 Q8Na2xla2lGsPdSw5sK8AnO9hub9nZzpN6/vNvgC6bjBYkVx2eehqATmB9odKmGi7Ou3K
	 V2uA8dkPQ108Xmu6YLOlxvC3rCoz84BU92RaMrf6fxTfYfKsjulpqIa+sCwp2Z/XQ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274347;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=34N/BjXhcBLXYZP7c04nylUXnsrKDfD7atUtsW22hioY8XTdnxMx8CAsSKs/gsVD4f8r
	 lNyWWCEl0LcLGhqvrMNwMMVnLWZZcz8xtruk2xuBE633NFbL1rW6APU9jSwMylGxGgYUY
	 U5R49Oh8cxyaE1GCNp2hrdD/Qn7iODyNrC7geCC7X9hA9rl38nRVkrGL7ndFjysGH79S+
	 H4RfiQ/Nyt8dcctzhn8HJwIof1W78B/q2ZpaPoc+My9EOYbq/JnMKtNwaYt1cTxYGdiXN
	 p8/CobtEe4d/is6gLcCVWwOxRNeAHVSRieEmSOWuwHKzD4tm1nj0JniapjXb1AUCT0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CEam+OvC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178DB606A31D;
	Mon, 14 Dec 2026 18:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CEam+OvC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B96DE1F00936;
	Mon, 14 Dec 2026 18:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274346;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CEam+OvCBOrfElqgu9egQ8U64W8LnPzNtRFYJp5Xdn2zM/z9gVHHHIiOk8ucRLGyj
	 FEMyA1Aif8FjdNE+6JX3cZvZCn1yGmlPkd7CIuOGix9+E91R+H0pUUhu0kIkYMn8GC
	 4spAstQh+sPz43+XAOIrIaTtetqoZbqFEb1VmCeMQ92PNaT18DdD95hQFczWAuj+m4
	 VN+eP/+J9YxbhVdsLFfNJfQXxfuCaURa3/XMpLIurv8jj2VrfssJVBwmsCYcO6NVlY
	 +p6ZFD3r3nLpoXTLRMx/SU/kXV8+D/9UyKPbLIxhtCT4dJRnMOfQ5YHk2uVrWBttI3
	 oK4INTx8+oPFQ==
From: netdev-bot+sinfo@kernel.org
To: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Cc: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Florian Westphal <fw@strlen.de>, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, Josef Bacik <josef@toxicpanda.com>,
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org,
 Lin Lei <llleigoing@gmail.com>, Zqiang <qiang.zhang@linux.dev>
Subject: Re: [PATCH net-next 00/13] mptcp: misc non-urgent fixes for v7.5
Date: Mon, 14 Dec 2026 18:52:25 +0000
Message-ID: <179727434522.3294.9541786085528612837@kernel.org>
In-Reply-To: =?utf-8?q?=3C20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-?=
 =?utf-8?q?v1-0-93da7d8d2e37=40kernel=2Eorg=3E?=
References: =?utf-8?q?=3C20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v?=
 =?utf-8?q?1-0-93da7d8d2e37=40kernel=2Eorg=3E?=
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
