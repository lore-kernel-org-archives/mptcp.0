Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044946;
	b=Sv7lg03WJNtmNX0fEOytZRBwuOvDafV9Jou0Qo+glhglhta62cOvSxSiYd1DksKfxG19
	 Sqrl9ESqCuEGqZnKCBEBM4k9E5JLY84JHE8Fm01LRimqjb/YsWy6qhbW3OVEth0YsyPJM
	 Ie8A0pBF3jXSmAVbpZkcD7R+iyv7QbMUhleYSZL1jZ1ptXsiAprYeXHtO1+j4tFdtN28s
	 kC6ZeyK6XPNvyoHRkK89JvBt++Z0kn+/uewehGdH3I9i3Zuk3G9M8lsWG/dIpuCH/fV4U
	 3xzw3awAaH7DOecbiY0XZuEPlfw9XRBtQBuUiPwC0lMqmQ+4fiCPOxkkGnvHI26nWTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044946;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=qD1n8k23v2HFnXd0lR04G8t6CKHO62ubcLNHudzEk0DJfdfWOe/kxIPhnbFHBtEW/2J0
	 MC31GURXbmEbnePp/btROBr4Guv2/ypkstVaVZ691CvnZo/2DgB9OE8jD4M5dc/XlLsfn
	 qICEKS9LGZCxUfdMoM+M2JSBYyiE1HEKLsFoxL+2nhnPGQ7EJLDEzKupq2a5kd9QA4ukq
	 PgRZh6ee+6usnpodV6HpD3K2NlNIwiz6ibxMhx1xc7JVzFWNIyXPpecAL4Rwj8GPUJyNw
	 jMWLlzrWfKp++iWF1fgOA1b4wH70qFWohHEDNojMLppKOL8e+2xDarHzG0dDfTleHEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fM0c3U9d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53009606A31A;
	Wed, 23 Dec 2026 16:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fM0c3U9d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FEE01F000D9;
	Wed, 23 Dec 2026 16:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044945;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fM0c3U9d0U140N9uLBvM0Noof0Jq5+59fU0IGhelPvRYJTAMZjMCpsGUzgKCBqy4x
	 RJm74ZnG4Ksl/loTB4aNL7HAVXQdYIypJrcuRXddI/TJhAutGMQKYnRdfJvxs/2tgn
	 woiJYo1HbKKnsHwSIOyxVfvp/0DJJismfpx2Fu5nxjx2jKpPzkHK7cWKJDV7LlaQZz
	 XB/QW2MTcG3fwJKLFvqGqEOA3hykUMh7ZZBieoPGvrexqqja8BAVd9h1XNY+z7ddTA
	 wSPQq6oflQbB8pdAXiCZzHwsc7NXKUdIx4/ec2zpDeY0PYl0RPZw7y6Gugx/P3dOkK
	 YWFBGRrPCwvFQ==
From: netdev-bot+sinfo@kernel.org
To: Hang Nan <2122295973@qq.com>
Cc: Matthieu Baerts <matttbe@kernel.org>, mptcp@lists.linux.dev,
 netdev@vger.kernel.org, Mat Martineau <martineau@kernel.org>,
 stable@vger.kernel.org
Subject: Re: [PATCH net v6 1/4] mptcp: take token lookup references with
 acquire ordering
Date: Wed, 23 Dec 2026 16:55:44 +0000
Message-ID: <179804494497.3287.4400854298783029906@kernel.org>
In-Reply-To: <tencent_B18CF480B2D00B79FB536280A75524DB2F07@qq.com>
References: <20261223164811.81548-1-2122295973@qq.com>
 <tencent_B18CF480B2D00B79FB536280A75524DB2F07@qq.com>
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
