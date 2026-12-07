Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676779;
	b=GVHwcDj1C6zRYvOfhgooL4PFmZ6r5oMjiucpSi/SSIJOGZvfKELQxMilz5zNoE9555FG
	 cZ4cRaUquI7N8SnmctIhwE1yhY/R4jwku5LmuXX7uh7edCTevvHMaOyOWi4y5Opu0cE1z
	 +FPeOa/J6YQCWnu9TmrzF/NuvsWtr8cCBMGb1tS8lxW2wzd6fwQVNNuJm94OTtE5fiILK
	 rQS9XAzg76T76StzCvMqDOcC6ot6JMMVjOy/sTfoFoOVGvrkEfapC7fx5hkexOsluamMv
	 RR837olcK7LIdfoaxhVd3FkQz8vx8PvAM4IOUkEXrvfeKGKN58KedjfQIdWmE9oFFng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676779;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=GWKjw6AwObkEClhSTxB6berYNE4FAsMKK2VjcyebtDe/NvGxvtZYGrPRxEIv5lBMZpxW
	 m4X144lbEg5oR/49ImdRyGncMSipKD38sayVFsKippXiI8JjqJOFQp8TBy2B9DKpOoMkh
	 cCDet370vEaDDr9ozyEmkVF1MdEZrjJN5Y4e+j7+zmGMAK+s+No2rtjLa4izd/bIhQB8t
	 WYsn7x0uSpOMWQRKbnpBo0h5YjylGqrTGlFY0q/t2Hh7MSlSiaUybx2obYDMvofgXCS/r
	 Bfh/dffMv0hSuu26vXhqHuu8W8+SUk9ZNSz9pjfsV7dHuPZdO40CcbNORy9D8CgQDaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPfWF5q9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA53606A31C;
	Mon,  7 Dec 2026 20:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPfWF5q9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A3481F00936;
	Mon,  7 Dec 2026 20:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676778;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OPfWF5q9SbbRBCVd6yJlYv84NhMs2BaLzOQPlaYh5WimPCB9wrcWUWhpULxBLd51V
	 Mb33zeFCgVzPE3sYiu5T2T8fqbDLfMViFwRxRLdNRWr/hbvKv99wpnbM+MJY8k6TU8
	 L7eRkFD0nrBjHRJoKASJ/x52PN6E2yCVpK4CozTEg4aSH818VhaRpNzyirTAVKbyWD
	 aZDM3nyW+20Irp9hUf8uzUZ1/BWMKeJCX3MARQTAbUS4l8Xlh3fsNnj6qAgr7rXYjs
	 7VGxQXDCUBHEQE4kof/kk22Mr0Pw1oxG529w7gkqAG4F7evLCLoapT4d1M+dEgSrWe
	 +JWuekFX+X0Vw==
From: netdev-bot+sinfo@kernel.org
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>,
 Geliang Tang <geliang@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Kalpan Jani <kalpan.jani@mpiricsoftware.com>,
 netdev@vger.kernel.org, mptcp@lists.linux.dev
Subject: Re: [PATCH net] mptcp: pm: reset MPC endpoint ID after flush
Date: Mon, 07 Dec 2026 20:52:57 +0000
Message-ID: <179667677763.3307.15280781782176431140@kernel.org>
In-Reply-To: <179667007695.285824.12551496470670154530@skku.edu>
References: <179667007695.285824.12551496470670154530@skku.edu>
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
