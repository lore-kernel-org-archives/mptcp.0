Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449703;
	b=NcssAXIoyqfvgOpQ0yjr3EGBM7yomGGUCgWcTKd478wLhlkakXcwAx7HHmE3JZCh53Dz
	 xDY0pcaFc2aCS87f8DH2DhvaKwLjMJKFbQTaC2jXBEJ61SKYNI7p2dEEBBOMo4f5Ontx1
	 8RETJ5xVGWdN4TSXHBAM81c9ILfw/DVVJP5x7Q2G4yuUYdYpKOKga2GJ66QWL9seP8mkA
	 gHzRq8ixYP39E8z5tXQ0RQlsnrQqVn2x3CON8Tw06+Koy12WxYUtW1lXPBnjYzs2gye9d
	 aAviuTOBm8s4mCKbLx7ovu0adG7l5VKobi7zEOVmaca7iDVN1uETJ1GEVmCEifeF0yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449703;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=wvmgemXk6UTrBoSr8YSI1s9LlN5NkzM2ME0MRi85pfwgJogdsox9CQKeVN/dVTJOANXq
	 xpYYGVD2pWIE/lIUGZTYET4WtjvCRLHY2XkgnzVUYGM5oWW0pAOzgz8DqzBAl8Xj/23kT
	 K3SE/SVWNo3s/VDUxwqroD9egMctGifcFUlhEV2++5RQT6Sc9LqmeLwwPNB8GL8zQ60Ht
	 XBkmLpai4paU+bcJoxftujxodLyI2uhcr7aIxLUm4psYw760YBHpVRUpjOzldjA2MSe26
	 GJwQxA0cklI633gbK70bAkk3pzbilrtFHB7Cy+C02PisWE/VPXByZUoj7DQFMadA0Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iULpFQ9E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F072606A32D;
	Sat,  5 Dec 2026 05:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iULpFQ9E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C4DB1F00A11;
	Sat,  5 Dec 2026 05:48:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796449703;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iULpFQ9EE4woQF2TY1gTOFIflMOMXNICUT6tlJeXzQ0Dav4tEJIcexmEV9gGQkEC4
	 ELkIyXBgZTJAXmHmQeL3MQLNaHKjtcAxerra9kttxcSh81H73AdgpDrH2FS+Uik0fs
	 5kaDAIlcVRTAUSqEpn5HldjSaBCTOgVYWyFkAGEzXZpNJm15QfDdpgruV2bQJyj/hB
	 4u7UqElxyyueUEkrwT+FFWNa8hLIU9h5jTgb2GVq3d+lB2nK++gx4l/IFQzn6dtG4b
	 gok0lD7KFhlxp3bVRpoScTiWwk+4BsyjBa09n/ViqhQzhYfBucqQrEqgIyh3W+/Jlg
	 VpuZ2/ifrZH1g==
From: netdev-bot+sinfo@kernel.org
To: Shawn Shao <shawnq1@163.com>
Cc: matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 mptcp@lists.linux.dev
Subject: Re: [PATCH] mptcp: reject negative MPTCP_INFO lengths
Date: Sat, 05 Dec 2026 05:48:21 +0000
Message-ID: <179644970183.3305.2395948293114271592@kernel.org>
In-Reply-To: <20261205054241.2964578-1-shawnq1@163.com>
References: <20261205054241.2964578-1-shawnq1@163.com>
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

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
