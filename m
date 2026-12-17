Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537019;
	b=cuCAvdQG0IIHn4FwvqV0x1SHSIsqdanldm5d7INNXrHLd284deJjMeDCEEBmWW5eb+9i
	 FOLR7rVffwn9CHbcIzWBoeQ/LUpdxtLhC1f00x8SHyn+CwNuaNk60vVAQNaHrcrIoRthU
	 waPXGpXk9nLMyVDiuQmYwj19QlUUKfhxdJcNA9Tln4o3/lQkRi+EoAVMvZPs8LwEOfffl
	 1ps27GBpZ1Oimppr5bvsvrEuqqaPGMW5rFYGNnJ6nSfiTb4nf8m7hvLOmJ8Qx9ILjWEMt
	 pi3izzHxCcRzBqHt49+GCAHV1hJ021BQJzu3+DtazCm9IfgUw57CGF+sl1u8BnHjV6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537019;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=pGYZSFcL93RuaQRpQL+t9E1FEKctvUznNjiQJW/rPtHloVrc59kkOEf0oTiZqidBobyb
	 QT1MPLC7ToId4cTA6SIDvgdIKgCYzkieL/GmQeiWlBZKrsJwQXSo+OQ0JyBSd70M0cJO2
	 RRgYia/jmicsbx9gjMBz5DgetF2DGFq8ub3ZYoigMSE6TPBJZnTg8v5HS86Aevhav3Alh
	 ZPlEy1kr7MfrRNeQP5GqDHdxCxfp7aHKe2v7OqsF0TBJ9wHEiaVynNDi2Y44QPheFqSGz
	 SAcASIdsp1T+OYPGKZzerQxMYZ4UWZ66SRjTJmA+PJtDFOqn6pcQrDnQTB9C7EEgA3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ap08vxVg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18528606A338;
	Thu, 17 Dec 2026 19:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ap08vxVg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D37331F000D9;
	Thu, 17 Dec 2026 19:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537018;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ap08vxVgiBT5zPX1zTVkKaFgH05dC/2T2ZnqAjXh2Bx185L+04D9GmOsCnIRqeF+D
	 clJ8YZUzjingzWOzBE2ssscYObhFDUtA8IiAn379HHJ2n1q6ghSz6jNxrF68x245B+
	 9J18ZsOCCH0cPphzIYL78UWTe/9MGkVRUFtKHCnnzFXDnt1ErT0UYDUQnyMTc9gDHR
	 5KpnhAMa+jodCbEGlx26wJn+tsB5K0DNPfJ1Ylz654vVo3LespUu1lPJUCiTXxieAO
	 56v8fuq/yu0P7ps0jY/aQ1C6WY9D1rxRRWxS2sGOAA24lhUbTYwCYbRAtTu5h3hoPZ
	 DXlsvOROzAbrg==
From: netdev-bot+sinfo@kernel.org
To: Matthew McKeever <matthewmckeever767@gmail.com>
Cc: matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, dcaratti@redhat.com,
 netdev@vger.kernel.org, mptcp@lists.linux.dev
Subject: 
 Re: [PATCH mptcp-net] mptcp: diag: do not dump a released subflow context
Date: Thu, 17 Dec 2026 19:50:17 +0000
Message-ID: <179753701737.3303.12472617319776034737@kernel.org>
In-Reply-To: <20261217194500.1004935-1-matthewmckeever767@gmail.com>
References: <20261217194500.1004935-1-matthewmckeever767@gmail.com>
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
