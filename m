Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176591;
	b=ctbPGAyLLe+IjpPl3oBYHs+9sq6v01HjRhMNYy2f+cbu0JBDMf1jWRwC47+15hL7Hvj6
	 qaIYJp9hKg6FAggT5LbKl/68GGTitbbgqtoFi0C2MGNs64YIwGM+XAIGHSCeftOlZEkKK
	 7x187bHlvctcT/Hm1iUTjkkIa8TiRaQMvmKV19W5+pDpDUKoJIvvuw+oRjJekl+jxbJ89
	 H3VrUqKm2vHioZ1eK3wC9rXLBSuqWtyZmD21ql7zlQPff26xXtx66P+++cx1TYnH0bvnX
	 heE6vl5Z6sy24xb4lg1Ktd7hzL5ulBj0zdaePcq4IT0chuZFd/+lJfJGq6oZFwAeVhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=LOrUkjsADshl9gFUzf0eOkdh8HwgdRepWNuz9kk9+Op5NM3EhsY2734ln2nMq0YKjDO8
	 FYDvcG5HXCgNWt2W0aiz3dn8z5E+bRrLkIgBIdnVUGW4V60E1YuVw7hgR84VpCYR8EqFo
	 51r2fOD77J/0pJOsVM8y4CwmG5u3WoHtqfR6ddgXYZRFYo53quA5n2t39d9SxvJM3xl3M
	 mCkYRDSQCM+CQGDb80H6RaHBpvazR2al0iR8QuEtJ/LqpGz9FnhhtDESLTnr+22oHSTIf
	 Cjcz/+/j4FYEUB/CBNvqo02xhKy4XSodkIa72CC5m+NlSeYmoR1Ml8udomLQfV0C9uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mdi/PTyx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618BA606A31A;
	Fri, 25 Dec 2026 05:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdi/PTyx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4301B1F000D9;
	Fri, 25 Dec 2026 05:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798176590;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mdi/PTyxNPfZz3uBSEFsOx4t+QUkMVYIQa+Kxf4nszu2liG48d/tk84AbqqxMtMNA
	 6k9ZNTWp9Xto+5hCczOg6v3/hRC5Rr+f3yywEL+KVGgpcyejlvxx50Rrtwk+WeH1/F
	 07IhMYUvjBU4pJwNbdZtbyCDz8fzfLf1QpczM+aGesR5btTGA49jOsnHEvCbm9PG+4
	 8XmOqBNtXgDbzhjHD5JWyLuQZ1sXCNNU/uTdQtzZ1EnePN4o/1UNC7B26G4UcyUdlJ
	 Ulb+vkNm6RzPHOhuyzSI90PqEQt0oeQm+daUBTERXtKt1zTRJgYQ0ZqpCArkPasRlM
	 DjrY4SaC3q2RA==
From: netdev-bot+sinfo@kernel.org
To: Christopher S M Hall <christopher.s.hall@intel.com>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>,
 John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Jason Xing <kerneljasonxing@gmail.com>,
 Andrew Lunn <andrew@lunn.ch>, Matthieu Baerts <matttbe@kernel.org>,
 Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>,
 Neal Cardwell <ncardwell@google.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, mptcp@lists.linux.dev,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH RFC net-next 00/10] Add support for software timestamping
 using auxiliary clocks
Date: Fri, 25 Dec 2026 05:29:48 +0000
Message-ID: <179817658876.3287.6771753831536405893@kernel.org>
In-Reply-To: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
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
