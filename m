Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887353;
	b=d0LbJmhzGt0WISoGells74tJE3CcBQ+JE0CPcqnP9OoIvISWapZYOP2sv7OaMDU0sj71
	 X/wM9dtA0VhLApKdDxHgfSxKidm50LqE5+XBSqcYNcsc3AQIGT+v9xdxuFxx4rS3cIYAU
	 F9gS/gIJwOYGMVV8Rfx8A9ND3wO/s437/k5N0OBQ2OlEILVu7WRzBB3LbfN57uO8+fk6G
	 Itd1mNhWv148tXjzmxCORo7g66BNM8TIOLQetsM6OroHUt9B4xAqbAJCVmTUOvP0Y/+Vd
	 N7TNxpOZZVc1VfSoKav2oGihiT2ylGWCRzlaKyJddsB6H6iFCIJQiLITckwMnX1uevA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=IRHftKjJVQXQFHgd7DtP7+PmapympLBhUu8KFVkZkxGA5I5MTtf6HE8XX3mOO/pjCa8K
	 Op3p7uRzMtsaEahsqYm6rOA4IGHjMK0+wANV0pR9PaPUQ9ZHkvO24UHHBYrEFECE5byF9
	 SjRmzYskmRSIyH0yOIsScKVkkVYDIWX1huka+xbJjA1DfM3gezrOu7rjoGEkqrfPQl3uW
	 z7Ry6STY4BJ9j8NvN/oFKsoC04A5KJQMPJlMSykoT2NsaNSjqO2uIR5a5qtd1v4bM8v7/
	 lxUADm3uo3CYW9dIykPKaS1Nt77Dafk1pZT0rj7XsXxbWSjd4lU7DT+DDw7HohEXQ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxw89YOz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90986606A31A;
	Mon, 21 Dec 2026 21:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxw89YOz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DE501F000DA;
	Mon, 21 Dec 2026 21:09:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797887353;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dxw89YOzeiJNh2flGXHgmdcVFoKQ5F+J1b0xJOMB/t2y9KK0tzOsPpB401vF+FEDk
	 NC6l3UdEv/14F0PvYm9Jt9UK5GwzpZ4i1LM5nHTgKs50KaiRI7kSQRQnSvkG40lPTD
	 693MZbzYoSWvbL3lCPlou9ExMhbnhaMKcq4ZSvKRaUd35yysjDvyCOhaldvilTz5y+
	 7gRzAMmzsF/A5ezIW4jt47yuwxyMjYnfb4qsPblfBdudpRn28xay5StxWj2I4Dhx+T
	 8qb8F5R+a88YFMT3s3n0q5kDgt6E7G3MXmOxjUgbeKX0CWYDmsd28GmG3cQi4MS5NM
	 Od3xIQtJ6Tn2A==
From: netdev-bot+sinfo@kernel.org
To: Matthew McKeever <matthewmckeever767@gmail.com>
Cc: matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, dcaratti@redhat.com,
 netdev@vger.kernel.org, mptcp@lists.linux.dev
Subject: 
 Re: [PATCH mptcp-net v2] mptcp: diag: do not dump a released subflow context
Date: Mon, 21 Dec 2026 21:09:11 +0000
Message-ID: <179788735195.3287.6863595650944474136@kernel.org>
In-Reply-To: <20261221210317.1610900-1-matthewmckeever767@gmail.com>
References: <20261221210317.1610900-1-matthewmckeever767@gmail.com>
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
